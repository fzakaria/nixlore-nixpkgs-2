From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Sun, 31 Jan 2021 13:31:29 +0000
Message-ID: <111385.rc567426957@nixpkgs.nixlore.dev>
In-Reply-To: <111385.rc567393428@nixpkgs.nixlore.dev>
References: <111385@nixpkgs.nixlore.dev> <111385.rc567393428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111385#discussion_r567426957
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -503,7 +506,6 @@ in rec {
>      targetPlatform = localSystem;
>  
>      preHook = commonPreHook + ''
> -      export NIX_COREFOUNDATION_RPATH=${pkgs.darwin.CF}/Library/Frameworks

I think that the ordering might be enforced by `extraBuildInputs`, but just in case there is a simple bash logic in corefoundation-setup-hook.sh to avoid overriding `NIX_COREFOUNDATION_RPATH`.
