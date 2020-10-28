From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Wed, 28 Oct 2020 20:31:53 +0000
Message-ID: <101510.rc513741554@nixpkgs.nixlore.dev>
In-Reply-To: <101510.rc513732612@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev> <101510.rc513732612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#discussion_r513741554
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14793,11 +14793,11 @@ in
>  
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_0

Thank you for reviewing! Currently `wasm-pack` depends on it:
```nix
  wasm-pack = callPackage ../development/tools/wasm-pack {
    # Wasm-pack depends on a version of rust-openssl which is incompatible with
    # LibreSSL 3.1, so we explicitly opt for the older version.
    libressl = libressl_3_0;
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
so we need investigations but I agree with your point.
