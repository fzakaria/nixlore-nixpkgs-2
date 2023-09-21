From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 21 Sep 2023 00:20:19 +0000
Message-ID: <253876.rc1332303128@nixpkgs.nixlore.dev>
In-Reply-To: <253876.rc1327312502@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.rc1327312502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1332303128
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -258,12 +285,12 @@ in
>              src = pkgs.writeText "sudoers-in" cfg.configFile;
>              preferLocalBuild = true;
>            }
> -          # Make sure that the sudoers file is syntactically valid.
> -          # (currently disabled - NIXOS-66)
> -          "${pkgs.buildPackages.sudo}/sbin/visudo -f $src -c && cp $src $out";
> +          "${cfg.package}/bin/visudo -f $src -c && cp $src $out";

This breaks cross-compiling; `cfg.package` is for the host platform. This runs at build time which is why it used `buildPackages`
