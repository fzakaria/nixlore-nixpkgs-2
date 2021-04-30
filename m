From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: Fix darwin build
Date: Fri, 30 Apr 2021 14:31:46 +0000
Message-ID: <120936.rc623923497@nixpkgs.nixlore.dev>
In-Reply-To: <120936.rc623508003@nixpkgs.nixlore.dev>
References: <120936@nixpkgs.nixlore.dev> <120936.rc623508003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120936#discussion_r623923497
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
> @@ -93,16 +106,25 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [
> +    gn
> +    ninja
> +    pkg-config
> +    python
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild
> +    darwin.DarwinTools

`pkgs` is a bit different, since `callPackage` automatically supplies automatically supplies the required inputs from it. The same isn't true for package sets like `darwin`, `pythonPackages`, `nodePackages`, etc, hence why they frequently appear as package arguments. The less trickery done in `all-packages.nix`, the better, imo - it's confusing when only viewing the package file and, at least when importing packages from a set, requires double updates when inputs change.
