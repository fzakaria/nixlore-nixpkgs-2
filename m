From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Sun, 14 May 2023 07:33:06 +0000
Message-ID: <229867.rc1193091462@nixpkgs.nixlore.dev>
In-Reply-To: <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev> <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#discussion_r1193091462
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-TA27e0W0XSOC326lnO/mSlJNLGn6roJhd1CrQadWb/U=";
> +  };
> +
> +  cargoHash = "sha256-Q044nxI6VGGal9I31VuZeGLho4KIz/Rzg4Lrn1prj4Y=";
> +
> +  RUSTFLAGS = "-C strip=symbols";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];

I think the build failing is due to openssl. Looking at my old derivation it might solved with merging the following (and adding the deps).

```nix
  buildInputs = [ openssl ];
  nativeBuildInputs = [ pkg-config ];
  env = {
  	OPENSSL_NO_VENDOR = 1;
  	};
```
