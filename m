From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Wed, 24 Jan 2024 13:44:26 +0000
Message-ID: <250953.rc1464934333@nixpkgs.nixlore.dev>
In-Reply-To: <250953.patch.68a106ac1949@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev> <250953.patch.68a106ac1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#discussion_r1464934333
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,18 +1,46 @@
> [...]
> +    gobject-introspection
> +    pythonPackages.setuptools
> +    pythonPackages.jsonschema
> +    pythonPackages.mock
> +    pythonPackages.lxml
> +  ];
> +
> +  nativeCheckInputs = [ glibcLocales ];

```suggestion
  ];

  nativeCheckInputs = [
    glibcLocales
    pythonPackages.jsonschema
    pythonPackages.mock
    pythonPackages.lxml
  ];
```
These test-time dependencies should go to nativeCheckInputs.
