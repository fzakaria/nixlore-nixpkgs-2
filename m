From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: 1.1 -> 0.1.6
Date: Sat, 14 Nov 2020 10:29:39 +0000
Message-ID: <103767.rc523404283@nixpkgs.nixlore.dev>
In-Reply-To: <103767.patch.32160d80dc30@nixpkgs.nixlore.dev>
References: <103767@nixpkgs.nixlore.dev> <103767.patch.32160d80dc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103767#discussion_r523404283
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
> @@ -1,32 +1,25 @@
> [...]
> +, fetchFromGitHub
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +rustPlatform.buildRustPackage rec {
>    pname = "gping";
> -  version = "1.1";
> +  version = "unstable-2020-11-14";

I think it is preferable to have the release version. It builds just fine without the `LICENSE` file and we do not use the license file anyway?
