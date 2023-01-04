From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thefuzz: init at 0.19.0
Date: Wed, 04 Jan 2023 21:00:55 +0000
Message-ID: <209085.rc1061878746@nixpkgs.nixlore.dev>
In-Reply-To: <209085.patch.6de86d47d391@nixpkgs.nixlore.dev>
References: <209085@nixpkgs.nixlore.dev> <209085.patch.6de86d47d391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209085#discussion_r1061878746
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thefuzz/default.nix b/pkgs/development/python-modules/thefuzz/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.19.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-b3Em2y8silQhKwXjp0DkX0KRxJfXXSB1Fyj2Nbt0qj0=";
> +  };
> +
> +  propagatedBuildInputs = [ python-Levenshtein ];

`python-levenshtein` is an [extra dependency](https://github.com/seatgeek/thefuzz/blob/master/setup.py#L26).

```
  passthru.optional-dependencies = {
    speedup = [
      python-levenshtein
    ];
  };
```
