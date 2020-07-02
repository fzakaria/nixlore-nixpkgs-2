From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Thu, 02 Jul 2020 15:35:07 +0000
Message-ID: <90430.rc449093157@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r449093157
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>      unset CPP
>    '';
>  
> -  makeFlags = stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +  makeFlags = [ "PYTHONVERS=${python3.pname}" ] ++ stdenv.lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

Using `pname` is odd. If it just needs to be `python3`, then write `python3`.
