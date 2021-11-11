From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development: rename name to pname&version part 3
Date: Thu, 11 Nov 2021 21:50:29 +0000
Message-ID: <145265.rc747839391@nixpkgs.nixlore.dev>
In-Reply-To: <145265.patch.7678aa30b4f0@nixpkgs.nixlore.dev>
References: <145265@nixpkgs.nixlore.dev> <145265.patch.7678aa30b4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145265#discussion_r747839391
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/2.8.nix b/pkgs/development/tools/build-managers/cmake/2.8.nix
> @@ -56,24 +71,24 @@ stdenv.mkDerivation rec {
>      (concatMap (p: [ (p.dev or p) (p.out or p) ]) buildInputs);
>  
>    configureFlags = [
> -    "--docdir=/share/doc/${name}"
> +    "--docdir=/share/doc/cmake-${version}"

Still doesn't look exactly the same as before because `pname` can be `cmake-cursesUI` or `cmake-qt4UI`.
