From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Tue, 10 Oct 2023 02:54:45 +0000
Message-ID: <229810.rc1351274940@nixpkgs.nixlore.dev>
In-Reply-To: <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1351274940
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -1,38 +1,102 @@
> [...]
> +  boost' = boost.override { stdenv = clangStdenv; };
> +
> +  db' = db.override { stdenv = clangStdenv; };
> +in
> +rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
>    pname = "zcash";
> -  version = "5.4.2";
> +  version = "5.6.1";

This also needs a src.hash and Cargo.lock update.

I'm happy to push a commit that does that, but I wanted to check with you first.

```suggestion
  version = "5.7.0";
```
