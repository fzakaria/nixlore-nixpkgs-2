From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftoipe: init at 7.2.24.1
Date: Mon, 18 Oct 2021 15:29:58 +0000
Message-ID: <141878.rc731054581@nixpkgs.nixlore.dev>
In-Reply-To: <141878.patch.57af39129bb5@nixpkgs.nixlore.dev>
References: <141878@nixpkgs.nixlore.dev> <141878.patch.57af39129bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141878#discussion_r731054581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdftoipe/default.nix b/pkgs/tools/graphics/pdftoipe/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +  sourceRoot = "source/pdftoipe";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ poppler ];
> +
> +  installPhase = ''
> +    install -D "./${pname}" "$out/bin/${pname}"

```suggestion
    install -D pdftoipe $out/bin/pdftoipe
```

Using pname makes the code harder to understand.
