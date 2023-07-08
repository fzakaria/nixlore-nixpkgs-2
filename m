From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sat, 08 Jul 2023 23:56:43 +0000
Message-ID: <241537.rc1257388061@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.6e14c963974f@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.6e14c963974f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257388061
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ales-erjavec";
> +    repo = "anyqt";
> +    rev = version;
> +    hash = "sha256-dL2EUAMzWKq/oN3rXiEC6emDJddmg4KclT5ONKA0jfk=";
> +  };
> +
> +  checkInputs = [ pyqt5 pytestCheckHook ];

```suggestion
  nativeCheckInputs = [ pyqt5 pytestCheckHook ];
```
Please use `nativeCheckInputs` here.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#handling-dependencies-handling-dependencies
