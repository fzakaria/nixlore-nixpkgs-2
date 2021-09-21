From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] document `cargoLock.lockFileContents`
Date: Tue, 21 Sep 2021 12:05:10 +0000
Message-ID: <138801.rc712971505@nixpkgs.nixlore.dev>
In-Reply-To: <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
References: <138801@nixpkgs.nixlore.dev> <138801.patch.02e3cd013038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138801#discussion_r712971505
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -122,16 +122,38 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +```nix
> +rustPlatform.buildRustPackage rec {
> +  pname = "myproject";
> +  version = "1.0.0";
> +
> +  cargoLock = let
> +    fixupLockFile = path: /* ... */;

maybe this will be more clear that its a string?
```suggestion
    fixupLockFile = path: f (builtins.readFile path);
```
