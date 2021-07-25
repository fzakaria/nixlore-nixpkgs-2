From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.9.27 -> 0.10.1
Date: Sun, 25 Jul 2021 07:10:27 +0000
Message-ID: <131415.rc676097389@nixpkgs.nixlore.dev>
In-Reply-To: <131415.patch.c39cde2537dd@nixpkgs.nixlore.dev>
References: <131415@nixpkgs.nixlore.dev> <131415.patch.c39cde2537dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131415#discussion_r676097389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -31,15 +31,31 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  ];
> +
> +  preCheck = ''
> +    HOME=$TMPDIR
>    '';
>  
> -  checkInputs = [ python3Packages.pytest python3Packages.pytest-rerunfailures glibcLocales git ];
> +  checkInputs = [ python3Packages.pytestCheckHook python3Packages.pytest-subprocess glibcLocales git ];

```suggestion
  checkInputs = (with python3Packages; [ pytestCheckHook pytest-subprocess ]) ++ [ glibcLocales git ];
```
