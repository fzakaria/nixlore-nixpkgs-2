From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] languagetool-rust: init at 2.1.1
Date: Sat, 27 May 2023 18:38:25 +0000
Message-ID: <234458.rc1208099063@nixpkgs.nixlore.dev>
In-Reply-To: <234458.patch.ac7c0ee7e1ad@nixpkgs.nixlore.dev>
References: <234458@nixpkgs.nixlore.dev> <234458.patch.ac7c0ee7e1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234458#discussion_r1208099063
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/languagetool-rust/default.nix b/pkgs/tools/text/languagetool-rust/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-8Q+Li4wLkS9/HlSdtfOFnojtUBojO3oUpNHkyOu5clA=";
> +
> +  buildFeatures = [ "full" ];
> +
> +  nativeBuildInputs = [ installShellFiles pkg-config ];
> +  buildInputs = [ openssl ];

```suggestion
  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
```
