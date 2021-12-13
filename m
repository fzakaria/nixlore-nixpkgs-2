From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Mon, 13 Dec 2021 10:41:36 +0000
Message-ID: <146994.rc767603533@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc754286202@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc754286202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r767603533
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    ruyaml
> +  ];
> +
> +  checkInputs = [
> +    pytest

Using `pytestCheckHook`, that results in: `unrecognized arguments: -n -n 8`

```
Check whether the following modules can be imported: yamlfix
pytestCheckPhase
Executing pytestCheckPhase
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: -n -n 8
  inifile: /build/yamlfix-0.7.2/pyproject.toml
  rootdir: /build/yamlfix-0.7.2
```

I will check in the non-working pytestCheckHook variant, maybe some automated check has more information.
