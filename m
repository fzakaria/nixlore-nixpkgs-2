From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: make patch urls reproducible
Date: Mon, 09 Oct 2023 15:32:42 +0000
Message-ID: <258431.rc1350462985@nixpkgs.nixlore.dev>
In-Reply-To: <258431.rc1349882205@nixpkgs.nixlore.dev>
References: <258431@nixpkgs.nixlore.dev> <258431.rc1349882205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258431#discussion_r1350462985
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numatop/default.nix b/pkgs/os-specific/linux/numatop/default.nix
> @@ -16,12 +16,14 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      (fetchpatch {
> -      url = "https://github.com/intel/numatop/pull/54.patch";
> +      # https://github.com/intel/numatop/54
> +      url = "https://github.com/intel/numatop/commit/eab0ac5253c5843aa0f0ac36e2eec7612207711b.patch";
>        sha256 = "sha256-TbMLv7TT9T8wE4uJ1a/AroyPPwrwL0eX5IBLsh9GTTM=";
>        name = "fix-string-operations.patch";

managed to recover it: https://github.com/intel/numatop/compare/eab0ac5253c5843aa0f0ac36e2eec7612207711b...c1001fd926c24eae2d40729492e07270ce133b72.patch
