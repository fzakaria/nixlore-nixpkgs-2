From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Wed, 09 Mar 2022 04:12:19 +0000
Message-ID: <157061.c1062536066@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1062536066
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran in to this issue. Here's my current findings. First what appears to be working for me on 97.0.2:
```
LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/run/opengl-driver/lib/:$(nix eval --raw -f '<nixpkgs/nixos>' 'pkgs.intel-gmmlib.outPath')" firefox
```
With only the `media.ffmpeg.vaapi.enabled = true` set in `about:config`.

Okay, so for testing I've been using `MOZ_SANDBOX_LOGGING=1` to see what files are being blocked. There's a few options that are supposed to add paths to an allow list, but unfortunately they're not applied in [the RDD process policy](https://searchfox.org/mozilla-central/rev/9ca193b4233957439583f2eadabbd3cfb4cd9fed/security/sandbox/linux/broker/SandboxBrokerPolicyFactory.cpp#762-824).

I first noticed that the sandbox was blocking access to `/run/opengl-driver/lib/dri/iHD_drv_video.so`. The sandbox adds `/usr/lib` to the allow list, but of course that doesn't help here. It also adds anything in `ld.so.conf` and `LD_LIBRARY_PATH` though, so I put the driver in there. After that it then started complaining about `libigdgmm.so.12`, which is a build input of `intel-media-driver`, so I added that (there's a few others, but they at least didn't complain).

I don't know the best way to solve the overall issue. A partial solution seems to be to set `hardware.opengl.setLdLibraryPath = true`, but that still doesn't add the dependencies of the drivers. Perhaps some ldd magic in the wrapper would be better?
