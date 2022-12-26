From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weggli: init at 0.2.4
Date: Mon, 26 Dec 2022 15:12:07 +0000
Message-ID: <207828.rc1057271660@nixpkgs.nixlore.dev>
In-Reply-To: <207828.patch.e210e1a26322@nixpkgs.nixlore.dev>
References: <207828@nixpkgs.nixlore.dev> <207828.patch.e210e1a26322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207828#discussion_r1057271660
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/weggli/default.nix b/pkgs/tools/security/weggli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "weggli-rs";
> +    repo = "weggli";
> +    rev = "v${version}";
> +    sha256 = "sha256-6XSedsTUjcZzFXaNitsXlUBpxC6TYVMCB+AfH3x7c5E=";
> +  };
> +
> +  cargoSha256 = "sha256-Cj/m4GRaqI/lHYFruj047B7FdGoVl/wC8I2o1dzhOTs=";
> +

```suggestion
  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    command = "weggli -V";
  };

```
