From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3*: revert asyncio changes done in 3.10.9 and 3.11.1
Date: Mon, 12 Dec 2022 13:12:02 +0000
Message-ID: <205763.rc1045811428@nixpkgs.nixlore.dev>
In-Reply-To: <205763.rc1045791246@nixpkgs.nixlore.dev>
References: <205763@nixpkgs.nixlore.dev> <205763.rc1045791246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205763#discussion_r1045811428
X-GitHub-Login: vcunat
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

3.11 at least isn't so common yet, so it should be way smaller rebuild and thus could be fixed later.  I expect we might simply `fetchpatch` https://github.com/python/cpython/commit/3fae04b10e2655a20a3aadb5e0d63e87206d0c67 separately for 3.11.
