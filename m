From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Sun, 31 Jan 2021 09:07:37 +0000
Message-ID: <111385.rc567393428@nixpkgs.nixlore.dev>
In-Reply-To: <111385.patch.cb5cb29a7cd6@nixpkgs.nixlore.dev>
References: <111385@nixpkgs.nixlore.dev> <111385.patch.cb5cb29a7cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111385#discussion_r567393428
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -503,7 +506,6 @@ in rec {
>      targetPlatform = localSystem;
>  
>      preHook = commonPreHook + ''
> -      export NIX_COREFOUNDATION_RPATH=${pkgs.darwin.CF}/Library/Frameworks

The main reason this is set directly in the stdenv is to ensure that any usage of frameworks takes priority. The goal here is to link against the pure version as much as possible, but system frameworks also link against the CoreFoundation framework in which case also linking against the pure build causes problems.
