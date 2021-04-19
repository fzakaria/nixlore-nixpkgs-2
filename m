From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Mon, 19 Apr 2021 22:48:27 +0000
Message-ID: <119892.rc616226961@nixpkgs.nixlore.dev>
In-Reply-To: <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r616226961
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "2.2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0j3p0ckvkxaq3ng2f13bjhyxxiz0acm7yrsn7x5hmyjy0sk3mjcm";
> +  };
> +
> +  disabled = !isPy3k;

Only [Python > 3.6](https://github.com/browniebroke/deezer-python/blob/main/pyproject.toml#L27) is supported.

```suggestion
  disabled = pythonOlder "3.6";
```
