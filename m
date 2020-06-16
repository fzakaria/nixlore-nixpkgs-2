From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: 0.5.1 -> 0.6.0
Date: Tue, 16 Jun 2020 12:59:35 +0000
Message-ID: <90578.rc440829403@nixpkgs.nixlore.dev>
In-Reply-To: <90578.patch.bb70e10541ec@nixpkgs.nixlore.dev>
References: <90578@nixpkgs.nixlore.dev> <90578.patch.bb70e10541ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90578#discussion_r440829403
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
> @@ -1,30 +1,26 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
> -  checkInputs = [ tox pytest pylint mypy black ];
> -
> -  checkPhase = ''
> -    tox
> -  '';
> +  checkInputs = [ git pytestCheckHook ];

I presume this skips running the type-checking, linting and formatting checks from the [`tox.ini`](https://github.com/mystor/git-revise/blob/v0.6.0/tox.ini). Not sure if all of those are worth keeping (the mypy probably is at least), but felt worth noting.
