From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyosf: init at 1.0.5
Date: Tue, 01 Dec 2020 23:23:56 +0000
Message-ID: <105618.rc533789893@nixpkgs.nixlore.dev>
In-Reply-To: <105618.patch.120ec5f97e86@nixpkgs.nixlore.dev>
References: <105618@nixpkgs.nixlore.dev> <105618.patch.120ec5f97e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105618#discussion_r533789893
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosf/default.nix b/pkgs/development/python-modules/pyosf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "1fkpmylpcbqa9ky111mz4qr1n8pik49gs7pblbb5qx6b54fzl5k2";
> +  };
> +
> +  preBuild = ''export HOME=$TMP'';
> +  propagatedBuildInputs = [ requests ];
> +
> +  doCheck = false;  # requires network access
> +  checkInputs = [ pytestCheckHook pytestrunner ];

if `doCheck` is set to false, `checkInputs` are useless.

In addition, when no unit tests are available you should use `pythonImportsCheck`.

```suggestion
  doCheck = false; # Tests require network access
  pythonImportsCheck = [ "pyosf" ];
```
