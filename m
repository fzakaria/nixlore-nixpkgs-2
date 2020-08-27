From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: supply pamEnvironment
Date: Thu, 27 Aug 2020 10:15:24 +0000
Message-ID: <96218.rc478310253@nixpkgs.nixlore.dev>
In-Reply-To: <96218.patch.fe8d0c2e0b53@nixpkgs.nixlore.dev>
References: <96218@nixpkgs.nixlore.dev> <96218.patch.fe8d0c2e0b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96218#discussion_r478310253
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -83,6 +83,7 @@ in {
>        account required pam_unix.so
>        session required pam_unix.so
>        session required ${pkgs.systemd}/lib/security/pam_systemd.so
> +      session required pam_env.so conffile=${config.system.build.pamEnvironment} readenv=0

Pleae move it before the `pam_systemd.so` line, to make it consistent with `{sddm,lightdm,gdm}.nix`
