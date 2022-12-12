From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3*: revert asyncio changes done in 3.10.9 and 3.11.1
Date: Mon, 12 Dec 2022 13:21:04 +0000
Message-ID: <205763.rc1045820348@nixpkgs.nixlore.dev>
In-Reply-To: <205763.rc1045791246@nixpkgs.nixlore.dev>
References: <205763@nixpkgs.nixlore.dev> <205763.rc1045791246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205763#discussion_r1045820348
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -214,7 +214,10 @@ in with passthru; stdenv.mkDerivation {
>      substituteInPlace setup.py --replace /Library/Frameworks /no-such-path
>    '';
>  
> -  patches = [
> +  patches = optionals (version == "3.10.9") [

Fine, we can leave it as is and unblock just python310 right now.
