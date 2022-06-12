From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Sun, 12 Jun 2022 05:28:20 +0000
Message-ID: <177358.rc895102839@nixpkgs.nixlore.dev>
In-Reply-To: <177358.patch.29016c67a5e3@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.patch.29016c67a5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r895102839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -1,54 +1,81 @@
> [...]
> -    requests.Session.__init__ = lambda *args, **kwargs: pytest.skip("no network access")
> -    EOF
> -
> -    pytestCheckPhase
> +    # tox is configured to do things like build docs, which would require a test
> +    # dependency on sphinx. That's not necessary just to check the build, so
> +    # just run pytest directly.
> +    pytest tests

```suggestion
```
