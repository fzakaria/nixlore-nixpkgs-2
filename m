From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nsis: enable builds on darwin.
Date: Tue, 27 Apr 2021 20:40:23 +0000
Message-ID: <120903.rc621584391@nixpkgs.nixlore.dev>
In-Reply-To: <120903.patch.97c3b52ec16b@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev> <120903.patch.97c3b52ec16b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903#discussion_r621584391
X-GitHub-Login: veprbl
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

According to
https://github.com/kichik/nsis/blob/c81d5340487ff451ce6776be4fb7fade798797c5/SConstruct#L505
https://scons.org/doc/1.1.0/HTML/scons-user/x526.html
This should be able to take a whitespace-separated list of paths.

If not, you could use `symlinkJoin`.
