From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Sun, 09 Apr 2023 13:42:14 +0000
Message-ID: <224814.rc1161288279@nixpkgs.nixlore.dev>
In-Reply-To: <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1161288279
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -1,33 +1,47 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "cargo-test-macro-0.1.0" = "sha256-XvTKAbP/r1BthpEM84CYZ2yfJczxqzscGkN4JXLgvfA=";
> +    };
> +  };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ cacert makeWrapper pkg-config ];

`cacert` doesn't seem to be required to build, and isn't referenced by the output, so I think it should be in `nativeCheckInputs`.
