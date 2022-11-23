From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add libglvnd and fix electron flags
Date: Wed, 23 Nov 2022 08:12:12 +0000
Message-ID: <202352.c1324687302@nixpkgs.nixlore.dev>
In-Reply-To: <202352@nixpkgs.nixlore.dev>
References: <202352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202352#issuecomment-1324687302
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i can't reproduce the issue on my amd gpu but there's some vendored libraries in opt/DiscordCanary
> 
> ```
> $ pwd
> /nix/store/k1kcpdbqk7h9ssg2pqsvzc432g1wy2qf-discord-canary-0.0.143/opt/DiscordCanary
> $ ls *.so
>  libEGL.so   libffmpeg.so   libGLESv2.so   libvk_swiftshader.so
> ```

I've tested again and it seems that it only fails to find those libs when building with OpenASAR.

However the Wayland `--ozone-platform` is wrong either way, and works using this PR.
