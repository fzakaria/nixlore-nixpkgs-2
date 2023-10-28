From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 28 Oct 2023 02:10:56 +0000
Message-ID: <234651.rc1375147934@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209295854@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209295854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1375147934
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -28,6 +28,14 @@
>  , eggInstallHook
>  }:
>  
> +let
> +  modifiers = [
> +    toPythonModule
> +    (drv: lib.extendDerivation true { inherit (drv) updateScript; } drv)

Oops! I missed this one. Addressed.
