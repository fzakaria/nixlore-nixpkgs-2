From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccache: 0.2.14 -> 0.2.15
Date: Mon, 08 Feb 2021 19:30:11 +0000
Message-ID: <112412.rc572312205@nixpkgs.nixlore.dev>
In-Reply-To: <112412.patch.df8229bb4c3b@nixpkgs.nixlore.dev>
References: <112412@nixpkgs.nixlore.dev> <112412.patch.df8229bb4c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112412#discussion_r572312205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sccache/default.nix b/pkgs/development/tools/misc/sccache/default.nix
> @@ -29,6 +29,7 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [
>      openssl
>    ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

```suggestion
  ] ++ lib.optional stdenv.isDarwin Security;
```

Please add Security to inputs and iherit it from top level ``inherit (darwin.apple_sdk.frameworks) Security``.
