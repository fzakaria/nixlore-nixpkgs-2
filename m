From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmo: init at 0.18.4
Date: Tue, 11 Jun 2024 21:41:46 +0000
Message-ID: <257247.rc1635510692@nixpkgs.nixlore.dev>
In-Reply-To: <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
References: <257247@nixpkgs.nixlore.dev> <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257247#discussion_r1635510692
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cosmo/default.nix b/pkgs/development/tools/cosmo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      aarch64-darwin = "sha256-Nk/mhtgdOISc9JbnZAEQ/g6ubie+SnRM729zpG6/lo4=";
> +      aarch64-linux = "sha256-lPXbbF/Zr1+XRB04KxnVt7DxpJCN5xCinTxPDDg4h2Y=";
> +      x86_64-darwin = "sha256-tCjhQXsfyePHHeTz3zoz+dp9MPGo7ST1bGQjaM1OBgk=";
> +      x86_64-linux = "sha256-bwvOJAr0KoAI808OaGZB5uhG1J0dzrodr3ZXK5/9S7Q=";
> +      x86_64-windows = "sha256-3W/QzY7jcVxGkHsEsfNyhvDzca2TC/sTxN5/AOFZz/g=";
> +    }
> +    .${system}
> +    or (throw "Unsupported system: ${system}");

```suggestion
  hashes = {
    aarch64-darwin = "sha256-Nk/mhtgdOISc9JbnZAEQ/g6ubie+SnRM729zpG6/lo4=";
    aarch64-linux = "sha256-lPXbbF/Zr1+XRB04KxnVt7DxpJCN5xCinTxPDDg4h2Y=";
    x86_64-darwin = "sha256-tCjhQXsfyePHHeTz3zoz+dp9MPGo7ST1bGQjaM1OBgk=";
    x86_64-linux = "sha256-bwvOJAr0KoAI808OaGZB5uhG1J0dzrodr3ZXK5/9S7Q=";
    x86_64-windows = "sha256-3W/QzY7jcVxGkHsEsfNyhvDzca2TC/sTxN5/AOFZz/g=";
  }
```
