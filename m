From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.0 -> 13.3
Date: Sat, 06 Mar 2021 21:12:32 +0000
Message-ID: <115287.rc588931698@nixpkgs.nixlore.dev>
In-Reply-To: <115287.patch.5bc65364b9e1@nixpkgs.nixlore.dev>
References: <115287@nixpkgs.nixlore.dev> <115287.patch.5bc65364b9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115287#discussion_r588931698
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -7,21 +7,22 @@
> [...]
>  , isPy3k
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python-telegram-bot";
> -  version = "13.0";
> +  version = "13.3";
>    disabled = !isPy3k;

There is a [restriction](https://github.com/python-telegram-bot/python-telegram-bot/blob/master/setup.py#L107) on the supported Python 3 releases.

```suggestion
  disabled = pythonOlder "3.6";
```
