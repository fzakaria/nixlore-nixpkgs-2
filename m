From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codeberg-cli: Init at 0.3.5
Date: Thu, 20 Jul 2023 19:08:13 +0000
Message-ID: <215987.rc1269860260@nixpkgs.nixlore.dev>
In-Reply-To: <215987.patch.b5daaeea906e@nixpkgs.nixlore.dev>
References: <215987@nixpkgs.nixlore.dev> <215987.patch.b5daaeea906e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215987#discussion_r1269860260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/codeberg-cli/default.nix b/pkgs/applications/version-management/codeberg-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-KjH78yqfZoN24TBYyFZuxf7z9poRov0uFYQ8+eq9p/o=";
> +  };
> +
> +  cargoHash = "sha256-RE4Zwa5vUWPc42w5GaaYkS6fLIbges1fAsOUuwqR2ag=";
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices Security ] ++ [ openssl ];

```suggestion
  buildInputs = [ openssl ]
    ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
```
