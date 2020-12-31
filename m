From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: 9.003.05 -> 9.004.01
Date: Thu, 31 Dec 2020 20:38:26 +0000
Message-ID: <106936.rc550687464@nixpkgs.nixlore.dev>
In-Reply-To: <106936.rc550685574@nixpkgs.nixlore.dev>
References: <106936@nixpkgs.nixlore.dev> <106936.rc550685574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106936#discussion_r550687464
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
>  
>    buildFlags = [ "modules" ];
>  
> +  # r8125 has been integrated into the kernel as of v5.9.1
> +  broken = lib.versionAtLeast kernel.version "5.9.1";

Oh `broken` is a meta attribute. `disabled` seems to be mostly used in python-related derivations (in the derivation itself, not in the meta attrset).
Seems like `broken` is the only way to prevent a derivation from evaluating/building.
