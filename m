From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 04:41:38 +0000
Message-ID: <234615.rc1233512554@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233339571@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233339571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233512554
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -3,12 +3,94 @@
>  let
>    cfg = config.programs.dconf;
>  
> +  # Compile keyfiles to dconf DB
> +  compileDconfDb = dir: pkgs.runCommand "dconf-db"
> +    {
> +      nativeBuildInputs = [ (lib.getBin pkgs.dconf) ];
> +    } "dconf compile $out ${dir}";

The `dconf update` is used for packages with profiles and dconf keyfiles. The database is generated into the same directory in `/etc/dconf` as system-db.

The `dconf compile` is used to generated a database ad add it to a profile as a file-db. Only the profile is added to `/etc/dconf`.
