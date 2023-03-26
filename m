From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdhomerun_config cannot see HDHR-US (libhdhomerun)
Date: Sun, 26 Mar 2023 01:48:59 +0000
Message-ID: <223177.c1483969198@nixpkgs.nixlore.dev>
In-Reply-To: <223177@nixpkgs.nixlore.dev>
References: <223177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223177#issuecomment-1483969198
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an added sanity check I built it from source on both NixOS and Ubuntu...

```
curl -LO https://download.silicondust.com/hdhomerun/libhdhomerun.tgz
# nix-shell -p gnumake # on Nix
make
```

The result is the same...  `no devices found` on nixos; `hdhomerun device 10142C7C found at 192.168.0.19` on KDE Neon

![image](https://user-images.githubusercontent.com/4991612/227750771-ea652447-aeb0-4f7e-a0de-6961d4ef7f65.png)

Running `sudo hdhomerun_config discover` also did not make a difference.

Could this be some kind of firewall or networking restriction on NixOS?
