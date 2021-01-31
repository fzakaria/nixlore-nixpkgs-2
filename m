From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Sun, 31 Jan 2021 13:29:59 +0000
Message-ID: <111385.rc567426749@nixpkgs.nixlore.dev>
In-Reply-To: <111385.rc567363095@nixpkgs.nixlore.dev>
References: <111385@nixpkgs.nixlore.dev> <111385.rc567363095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111385#discussion_r567426749
X-GitHub-Login: veprbl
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

Thanks! :)
