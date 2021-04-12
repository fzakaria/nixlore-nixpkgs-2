From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: 1.8.29 -> 1.9.11
Date: Mon, 12 Apr 2021 13:57:56 +0000
Message-ID: <119226.rc611653166@nixpkgs.nixlore.dev>
In-Reply-To: <119226.patch.db8813af52b9@nixpkgs.nixlore.dev>
References: <119226@nixpkgs.nixlore.dev> <119226.patch.db8813af52b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119226#discussion_r611653166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
> @@ -1,18 +1,16 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "michaelrsweet";
> +    repo = "htmldoc";
> +    rev = "v${version}";
> +    sha256 = "0660829zjfdm6vzx14z7gvsfipsb7h0z74gbkyp2ncg3g2432s4n";
>    };
>    buildInputs = with stdenv;
>         lib.optional isDarwin SystemConfiguration

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ Foundation SystemConfiguration ]
```
