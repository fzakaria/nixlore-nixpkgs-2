From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Fri, 23 Apr 2021 22:47:45 +0000
Message-ID: <120472.rc619530467@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r619530467
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omrdatasettools/default.nix b/pkgs/development/python-modules/omrdatasettools/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    pytest omrdatasettools/ -s -k 'not ${lib.concatStringsSep " and not " disabledTests}'
> +  '';

```suggestion
  checkInputs = [
    pytestCheckHook
  ];
```
