From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Fri, 11 Aug 2023 23:53:44 +0000
Message-ID: <234615.rc1291892900@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1291892900
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -3,12 +3,158 @@
> [...]
>  
> +  # Compile keyfiles to dconf DB
> +  compileDconfDb = dir: pkgs.runCommand "dconf-db"
> +    {
> +      nativeBuildInputs = [ (lib.getBin pkgs.dconf) ];
> +    } "dconf compile $out ${dir}";
> +
> +  # Recursively lock values in settings

Looks like this should go to the lock commit?
