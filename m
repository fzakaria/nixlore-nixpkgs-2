From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 11:38:48 +0000
Message-ID: <212795.rc1166727233@nixpkgs.nixlore.dev>
In-Reply-To: <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1166727233
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -160,6 +160,20 @@ in {
>        };
>      } ./setuptools-check-hook.sh) {};
>  
> +    setuptoolsRustBuildHook = callPackage ({ makePythonHook, setuptools-rust, rust }:

The hook cannot depend on a rust version. How would we deal with when we need to build against a different rust version?
