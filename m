From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Wed, 24 Jun 2020 19:51:04 +0000
Message-ID: <91342.rc445133271@nixpkgs.nixlore.dev>
In-Reply-To: <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r445133271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "huggingface";
> +    repo = pname;
> +    rev = "python-v${version}";
> +    sha256 = "1f13rmqa0zy9x6hilk8j3pdly287ill6qs0xah6q7d0cj8pf5p8f";
> +  };
> +
> +  cargoSha256 = "0729md01sk3bygbba16bc7pbyh5rnl8c1mcrkydi648zlnnly3a0";

not entirely sure why, but this seems to create a different sha for python37:
```
hash mismatch in fixed-output derivation '/nix/store/47zy6vvwg0cslf1d8bx0d00x3f3azbj5-python3.7-tokenizers-0.7.0-vendor.tar.gz':
  wanted: sha256:0729md01sk3bygbba16bc7pbyh5rnl8c1mcrkydi648zlnnly3a0
  got:    sha256:0mp1ihq4977k8gmm4annqwlljbqfzmsa8rbpfqib01xfzavy8pii
cannot build derivation '/nix/store/ld60ya7x93ry9qnylgsvdnh246kgbwxf-python3.7-tokenizers-0.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/71ylyxpsf8yajz20d82071rz1klpqb56-env.drv': 1 dependencies couldn't be built
[8 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/71ylyxpsf8yajz20d82071rz1klpqb56-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/91342
1 package failed to build:
python37Packages.tokenizers
```
