From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 13 Nov 2022 22:27:48 +0000
Message-ID: <201081.rc1020974450@nixpkgs.nixlore.dev>
In-Reply-To: <201081.patch.ccd434854d60@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.patch.ccd434854d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1020974450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i -e s,/usr/share,$out/share, daemon/src/config.rs
> +    sed -i -e s,/usr/share,$out/share, daemon-user/src/daemon.rs
> +    sed -i -e s,/usr/share,$out/share, daemon-user/src/ctrl_anime.rs
> +    sed -i -e s,/usr/share,$out/share, daemon-user/src/user_config.rs
> +    sed -i -e s,/usr/share,$out/share, rog-control-center/src/main.rs
> +    sed -i -e s,/usr/bin/chattr,${e2fsprogs}/bin/chattr, daemon/src/ctrl_platform.rs

What crimes are they doing with chattr?
