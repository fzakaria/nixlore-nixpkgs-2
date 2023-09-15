From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Fri, 15 Sep 2023 18:01:21 +0000
Message-ID: <253876.rc1327626076@nixpkgs.nixlore.dev>
In-Reply-To: <253876.rc1327312502@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.rc1327312502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1327626076
X-GitHub-Login: nicoonoclaste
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

The change (74df71b13214e2c71b375ab5d6312224e9eb8bee) is deliberate: it doesn't make sense to check the syntax of `sudoers` with a (potentially) different version of sudo than what will be installed.
