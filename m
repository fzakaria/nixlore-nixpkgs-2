From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Sun, 31 Jan 2021 04:21:46 +0000
Message-ID: <111385.rc567363095@nixpkgs.nixlore.dev>
In-Reply-To: <111385.patch.cb5cb29a7cd6@nixpkgs.nixlore.dev>
References: <111385@nixpkgs.nixlore.dev> <111385.patch.cb5cb29a7cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111385#discussion_r567363095
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
> @@ -111,4 +112,6 @@ stdenv.mkDerivation {
>        ln -s Versions/Current/$i $base/$i
>      done
>    '';
> -}
> +} // lib.optionalAttrs withRpathHook {
> +  setupHook = ./corefoundation-setup-hook.sh;

As alluded to in the eval failure log, looks like you forgot to commit `corefoundation-setup-hook.sh` :)
