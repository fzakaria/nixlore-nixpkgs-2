From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Thu, 21 Sep 2023 17:44:09 +0000
Message-ID: <254801.rc1333409697@nixpkgs.nixlore.dev>
In-Reply-To: <254801.patch.373d42d1df0d@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev> <254801.patch.373d42d1df0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#discussion_r1333409697
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -189,6 +189,10 @@ in lib.makeExtensible (self: ({
>    nix_2_17 = common {
>      version = "2.17.0";
>      hash = "sha256-QMYAkdtU+g9HlZKtoJ+AI6TbWzzovKGnPZJHfZdclc8=";
> +    patches = lib.optionals aws-sdk-cpp.stdenv.hostPlatform.isFreeBSD [
> +      ./patches/FreeBSD-tests-restricted.sh.patch

All nix changes should be submitted upstream
