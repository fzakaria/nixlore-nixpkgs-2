From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Thu, 18 May 2023 09:26:14 +0000
Message-ID: <229867.rc1197603829@nixpkgs.nixlore.dev>
In-Reply-To: <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev> <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#discussion_r1197603829
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [ openssl ] ++
> +    lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # Some tests fail, because test using internet connection and install NodeJS by example

```suggestion
  # requires download over network
```
