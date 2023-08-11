From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Fri, 11 Aug 2023 21:44:11 +0000
Message-ID: <197478.rc1291797674@nixpkgs.nixlore.dev>
In-Reply-To: <197478.patch.cefb386e7813@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.patch.cefb386e7813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1291797674
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -1,36 +1,59 @@
> [...]
> +
> +    # Upstream doesn't include the lockfile so we need to add it back
> +    postFetch = ''
> +      cp ${cargoLock} $out/Cargo.lock
> +    '';
> +  };
> +
>    cargoSha256 = "sha256-QghbQYfoCd+ppNz/g5NlCnrFYpsjesQlcgMCEKUgN2k=";

```suggestion
  cargoSha256 = "sha256-eYNb3FJkOxwyWAs8fEyQOEqpD3Fw5tCokdh5ghO8kro=";

  # Upstream doesn't include the lockfile so we need to add it back
  postUnpack = ''
    cp ${cargoLock} source/Cargo.lock
  '';
```
