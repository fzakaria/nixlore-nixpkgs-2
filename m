From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Sat, 17 Sep 2022 21:02:31 +0000
Message-ID: <185183.rc973628376@nixpkgs.nixlore.dev>
In-Reply-To: <185183.patch.9caa413254bc@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev> <185183.patch.9caa413254bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#discussion_r973628376
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-DY5eBSx/PSmKaG7I6scDEbyZQ5hknA/pfl0KjTNqZlo=";
> +  };
> +
> +  postPatch = ''
> +    rm tests/test.rs
> +  '';
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];

`makeWrapper` is much more commonly used over `makeBinaryWrapper` for simple wrapping like this:
```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
