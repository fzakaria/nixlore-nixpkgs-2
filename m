From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cbqn: 0.2.0 -> 0.3.0
Date: Sun, 21 May 2023 06:23:10 +0000
Message-ID: <232821.rc1199704060@nixpkgs.nixlore.dev>
In-Reply-To: <232821.rc1199664094@nixpkgs.nixlore.dev>
References: <232821@nixpkgs.nixlore.dev> <232821.rc1199664094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232821#discussion_r1199704060
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -54,8 +54,11 @@ stdenv.mkDerivation rec {
>  
>    buildFlags = [
>      # interpreter binary
> -    (lib.flatten (if enableSingeli then ["o3n-singeli" "f='-mavx2'"] else ["o3"]))
> +    "o3"
> +    "notui=1" # display build progress in a plain-text format

Without `notui=1`? Then the build process uses more fancy progress output, rewriting the same line by outputting `\r` first. It's not strictly necessary here, but I guessed it might produce better logs in case there are problems in the build. The comment is taken directly from CBQN's [README.md](https://github.com/dzaima/CBQN/blob/master/README.md?plain=1#L47).
