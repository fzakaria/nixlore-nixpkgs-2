From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Thu, 13 Jul 2023 19:20:53 +0000
Message-ID: <218923.rc1262969035@nixpkgs.nixlore.dev>
In-Reply-To: <218923.patch.2995a890b547@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev> <218923.patch.2995a890b547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1262969035
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/cli.nix b/pkgs/tools/security/bitwarden/cli.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-ELKpGSY4ZbgSk4vJnTiB+IOa8RQU8Ahy3A1mYsKtthU=";
> +  };
> +
> +  npmDepsHash = "sha256-G8DEYPjEP3L4s0pr5n2ZTj8kkT0E7Po1BKhZ2hUdJuY=";
> +
> +  nativeBuildInputs = [
> +    python3
> +  ];

```suggestion
  nativeBuildInputs = [
    python3
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.cctools
  ];
```

Add this for `libtool` which node-gyp uses on darwin
