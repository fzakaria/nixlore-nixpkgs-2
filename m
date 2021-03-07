From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pure-cdb: init at 3.1.1
Date: Sun, 07 Mar 2021 15:58:37 +0000
Message-ID: <115333.rc589050312@nixpkgs.nixlore.dev>
In-Reply-To: <115333.patch.8597fe2032a0@nixpkgs.nixlore.dev>
References: <115333@nixpkgs.nixlore.dev> <115333.patch.8597fe2032a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115333#discussion_r589050312
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-cdb/default.nix b/pkgs/development/python-modules/pure-cdb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  # Archive on pypi has no tests.
> +  src = builtins.fetchGit {
> +    url = "https://github.com/bbayles/python-pure-cdb";
> +    rev = "a1f496a95b892c1304e637fb352f663c65eb2655";
> +  };
> +
> +  checkInputs = [ flake8 ];
> +  disabled = !isPy3k;

Upstream says [>=3.4](https://github.com/bbayles/python-pure-cdb/blob/master/setup.py#L32).

```suggestion
  disabled =  pythonOlder "3.4";
```
