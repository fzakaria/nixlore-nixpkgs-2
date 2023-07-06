From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Thu, 06 Jul 2023 06:30:58 +0000
Message-ID: <241458.rc1253993933@nixpkgs.nixlore.dev>
In-Reply-To: <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev> <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#discussion_r1253993933
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -1,39 +1,75 @@
> [...]
>            rev = version;
> -          hash = "sha256-GpZ0vMByHTu5kl7KrrFFK2aZMmkNO7xOEc8NI2H9k34=";
> +          hash = "sha256-Gc22Y2T4uO39jiOqEUFeOfnVCbknuDjmzFPZgk2eY74=";
> +        };
> +        nativeCheckInputs = old.nativeCheckInputs ++ [
> +          self.tomli
> +          self.tomli-w
> +        ];

```suggestion
        nativeCheckInputs = old.nativeCheckInputs ++ [
          self.tomli-w
        ];
```

It doesn't look like `poetry-core` depends on `tomli`, it only depends on `tomli-w`:
https://github.com/python-poetry/poetry-core/blob/0e16061b49decb4adf49df09309bc6d8f2c94e75/pyproject.toml#L42
