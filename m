From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python36: 3.6.12 -> 3.6.13; python37: 3.7.9 -> 3.7.10; python27/38/39/310: fix CVE-2021-3177
Date: Sat, 20 Feb 2021 07:44:42 +0000
Message-ID: <113659.rc579617066@nixpkgs.nixlore.dev>
In-Reply-To: <113659.patch.b94dc44b7e1e@nixpkgs.nixlore.dev>
References: <113659@nixpkgs.nixlore.dev> <113659.patch.b94dc44b7e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113659#discussion_r579617066
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -225,7 +225,7 @@ in with passthru; stdenv.mkDerivation {
>    ] ++ optionals (isPy36) [
>      # Backport a fix for ctypes.util.find_library.
>      ./3.6/find_library.patch
> -  ] ++ optionals (isPy38 || isPy39 || isPy310) [
> +  ] ++ optionals (isPy27 || isPy38 || isPy39 || isPy310) [

This expression is not used by Python 2.
