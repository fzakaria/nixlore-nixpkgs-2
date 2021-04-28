From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-msrv: init at 0.4.0
Date: Wed, 28 Apr 2021 13:29:23 +0000
Message-ID: <120961.rc622179880@nixpkgs.nixlore.dev>
In-Reply-To: <120961.patch.f2523614c103@nixpkgs.nixlore.dev>
References: <120961@nixpkgs.nixlore.dev> <120961.patch.f2523614c103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120961#discussion_r622179880
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-msrv/default.nix b/pkgs/development/tools/rust/cargo-msrv/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    };
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = [ openssl ];
> +
> +  nativeBuildInputs = [ makeWrapper pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
I'm not sure if you need `makeWrapper` here. On my system it also works without.
