From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Wed, 05 Jul 2023 03:59:04 +0000
Message-ID: <241458.rc1252509685@nixpkgs.nixlore.dev>
In-Reply-To: <241458.rc1252260064@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev> <241458.rc1252260064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#discussion_r1252509685
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -42,9 +43,36 @@
> [...]
> +      repo = old.pname;
> +      rev = "refs/tags/${old.version}";
> +      hash = "sha256-okI91Z9u5w7IHpPb9jL4Hb8+MkYJEF2qm0mqqCdyKbk=";
> +    };
> +    nativeBuildInputs = ((builtins.filter (i: i.pname != poetry-core-overlay.pname) old.nativeBuildInputs) ++ [
> +      poetry-core-overlay
> +    ]);
> +  });

I've incorporated your suggestions into the PR. I was unaware that the override would behave cyclically even back into the `poetry-plugin-export`'s `nativeBuildInputs`. This is far cleaner than the prior version- thank you ^^.
