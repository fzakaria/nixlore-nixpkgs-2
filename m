From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Tue, 04 Oct 2022 11:54:53 +0000
Message-ID: <193680.rc986773411@nixpkgs.nixlore.dev>
In-Reply-To: <193680.rc986752931@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev> <193680.rc986752931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#discussion_r986773411
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/default.nix b/pkgs/development/python-modules/pygobject/default.nix
> @@ -15,6 +15,12 @@ buildPythonPackage rec {
>  
>    patches = lib.optionals stdenv.isDarwin [
>      ./pygobject-2.0-fix-darwin.patch
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [

Also without `lib.optionals stdenv.isDarwin`?
