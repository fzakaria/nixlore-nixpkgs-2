From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: py2 -> py3, add manpage and run tests
Date: Mon, 25 Jan 2021 08:40:56 +0000
Message-ID: <110744.rc563543736@nixpkgs.nixlore.dev>
In-Reply-To: <110744.patch.430affdff56b@nixpkgs.nixlore.dev>
References: <110744@nixpkgs.nixlore.dev> <110744.patch.430affdff56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110744#discussion_r563543736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
> @@ -1,25 +1,32 @@
> [...]
>    };
>  
> -  # No tests included
> -  # https://github.com/redacted/XKCD-password-generator/issues/32
> -  doCheck = false;
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  checkInputs = with python3Packages; [ pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
