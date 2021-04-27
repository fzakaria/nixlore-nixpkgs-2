From: "maisem" <maisem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Tue, 27 Apr 2021 23:11:04 +0000
Message-ID: <120903.rc621678411@nixpkgs.nixlore.dev>
In-Reply-To: <120903.rc621584391@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev> <120903.rc621584391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#discussion_r621678411
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
> @@ -28,30 +29,34 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
>  
>    sconsFlags = [
>      "SKIPSTUBS=all"
>      "SKIPPLUGINS=all"
>      "SKIPUTILS=all"
>      "SKIPMISC=all"
> -    "APPEND_CPPPATH=${zlib.dev}/include"

> This should be able to take a whitespace-separated list of paths.

that's the first thing i tried, but it didn't work. i.e. as this is an env variable, I had to wrap the paths in quotes. (e.g. `"path1 path2"`. This led to it trying to use `"path1` and failing.

Thanks for the pointer to `symlinkJoin`!
