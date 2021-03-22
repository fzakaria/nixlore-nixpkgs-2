From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontconfig: Add CoreFoundation to buildInputs
Date: Mon, 22 Mar 2021 14:42:40 +0000
Message-ID: <98379.rc598778440@nixpkgs.nixlore.dev>
In-Reply-To: <98379.patch.3cb5d8ca8446@nixpkgs.nixlore.dev>
References: <98379@nixpkgs.nixlore.dev> <98379.patch.3cb5d8ca8446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98379#discussion_r598778440
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      expat
> -  ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation;
> +  ] ++ lib.optional stdenv.isDarwin CoreFoundation;

Thanks for taking care of this! I might be wrong, but aren't you missing "lib" as parameter at the top of the file (first pair of curlies?, Sorry, I don't know how it is called …)

Like so:
```
{ stdenv
, lib
…
}
```
