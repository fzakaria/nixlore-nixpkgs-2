From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwninit: init at 3.2.0
Date: Wed, 08 Jun 2022 00:44:25 +0000
Message-ID: <176458.rc891817948@nixpkgs.nixlore.dev>
In-Reply-To: <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
References: <176458@nixpkgs.nixlore.dev> <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176458#discussion_r891817948
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwninit/default.nix b/pkgs/development/tools/misc/pwninit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "sha256-XKDYJH2SG3TkwL+FN6rXDap8la07icR0GPFiYcnOHeI=";
> +  };
> +
> +  buildInputs = [
> +    (lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security)
> +    openssl
> +    xz
> +  ];

```suggestion
  buildInputs = [
    openssl
    xz
  ]
  ++ lib.optionals stdenv.isDarwin Security;
```

Again, do not bring darwin into the scope of the expression. List the dependencies directly.
