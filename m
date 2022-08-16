From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-compressor: Enable more tests
Date: Tue, 16 Aug 2022 13:48:21 +0000
Message-ID: <186298.rc946802353@nixpkgs.nixlore.dev>
In-Reply-To: <186298.patch.6a2abb1ea6ed@nixpkgs.nixlore.dev>
References: <186298@nixpkgs.nixlore.dev> <186298.patch.6a2abb1ea6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186298#discussion_r946802353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/calmjs/default.nix b/pkgs/development/python-modules/calmjs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    calmjs-parse
> +    calmjs-types
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +

Can you try the following:

```
preCheck = ''
  rm -rf src/calmjs
'';
```
