From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 17:28:22 +0000
Message-ID: <208376.rc1063633915@nixpkgs.nixlore.dev>
In-Reply-To: <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063633915
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
> +
> +  # patch zondax/hid dependency manually on darwin
> +  patches = [(fetchpatch {
> +    url = "https://github.com/ava-labs/avalanchego/pull/1194.patch";
> +    name = "update-zondax-hid.patch";
> +    hash = "";
> +  })];

```suggestion
  patches = lib.optionals stdenv.isDarwin [
    (fetchpatch {
      url = "https://github.com/ava-labs/avalanchego/pull/1194.patch";
      name = "update-zondax-hid.patch";
      hash = "sha256-ylL++zrXG9flGzMvSC6CgaXO4+Lnwi7AU3Zt3QFfZEo=";
    })
  ];
```

Only apply patch on darwin.
