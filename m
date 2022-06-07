From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.10 -> 1.9.11p1
Date: Tue, 07 Jun 2022 22:46:57 +0000
Message-ID: <176731.rc891768530@nixpkgs.nixlore.dev>
In-Reply-To: <176731.patch.5a24bb74d615@nixpkgs.nixlore.dev>
References: <176731@nixpkgs.nixlore.dev> <176731.patch.5a24bb74d615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176731#discussion_r891768530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
> @@ -14,18 +15,24 @@
> [...]
>  
>    prePatch = ''
>      # do not set sticky bit in nix store
>      substituteInPlace src/Makefile.in --replace 04755 0755
>    '';
>  
> +  # AArch64 build fix, remove when version > 1.9.11.
> +  patches = lib.optional stdenv.isAarch64 (fetchpatch {

I don't think this needs to be conditional
