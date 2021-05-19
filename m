From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlc: init at 1.11
Date: Wed, 19 May 2021 21:28:45 +0000
Message-ID: <123613.rc635596854@nixpkgs.nixlore.dev>
In-Reply-To: <123613.patch.9bc16d2c92c8@nixpkgs.nixlore.dev>
References: <123613@nixpkgs.nixlore.dev> <123613.patch.9bc16d2c92c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123613#discussion_r635596854
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wlc/default.nix b/pkgs/tools/misc/wlc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, requests
> +, pyxdg
> +, pre-commit
> +, pytest
> +, pytest-cov
> +, responses
> +, twine
> +}:

pull from pkgs scope
```suggestion
{ lib
, python3
}:

with python3.pkgs;
```
in this case, I think it's okay to use `with`, as this is a pretty plain python expression after
