From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Mon, 17 Apr 2023 09:43:26 +0000
Message-ID: <212795.rc1168439399@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166727233@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166727233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1168439399
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -160,6 +160,20 @@ in {
>        };
>      } ./setuptools-check-hook.sh) {};
>  
> +    setuptoolsRustBuildHook = callPackage ({ makePythonHook, setuptools-rust, rust }:

@Artturin is fully correct here. It really only uses functions there. In the end, only required function is `toRustTargetSpec`.

@FRidh as far as I can see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/lib/default.nix does not depend on Rust version.
