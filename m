From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Tue, 16 Jul 2024 13:20:51 +0000
Message-ID: <255937.rc1679385494@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.b50049c069b4@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.b50049c069b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1679385494
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-syntax.nix b/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  inherit src;
> +  sourceRoot = "${src.name}/fluent.syntax";
> +
> +  dependencies = [
> +    setuptools
> +    typing-extensions
> +  ];

```suggestion
  build-system = [ setuptools ];

  dependencies = [ typing-extensions ];
```
`setuptools` should be a build-time dependency.
https://github.com/projectfluent/python-fluent/blob/6836ef49c0fab588cd842b1bb310e43a91df0b34/fluent.syntax/setup.py#L29C7-L31


Could you please add `build-system` to others as well?
