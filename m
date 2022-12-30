From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostie: init at 0.2.1
Date: Fri, 30 Dec 2022 23:13:08 +0000
Message-ID: <208375.rc1059544454@nixpkgs.nixlore.dev>
In-Reply-To: <208375.patch.c653df755957@nixpkgs.nixlore.dev>
References: <208375@nixpkgs.nixlore.dev> <208375.patch.c653df755957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208375#discussion_r1059544454
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ghostie/default.nix b/pkgs/tools/misc/ghostie/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    sqlite
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Cocoa
  ];
```
