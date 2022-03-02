From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radios: init at 0.1.0
Date: Wed, 02 Mar 2022 08:00:53 +0000
Message-ID: <162419.rc817432968@nixpkgs.nixlore.dev>
In-Reply-To: <162419.patch.a49599d7bc30@nixpkgs.nixlore.dev>
References: <162419@nixpkgs.nixlore.dev> <162419.patch.a49599d7bc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162419#discussion_r817432968
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "python-radios";
> +    rev = "v${version}";
> +    hash = "sha256-3xRtOGY9DYnZN0g95213vWDbO3/XZZ5+s7A9sqNmO/w=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "--cov" ""

Upstream doesn't set a version for the `pyproject.toml`.

```suggestion
    substituteInPlace pyproject.toml \
      --replace "0.0.0" "${version}" \
      --replace "--cov" ""
```
