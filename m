From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Fri, 19 May 2023 09:30:14 +0000
Message-ID: <231118.rc1198751212@nixpkgs.nixlore.dev>
In-Reply-To: <231118.patch.6d9ef6b7c1a1@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev> <231118.patch.6d9ef6b7c1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#discussion_r1198751212
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apricot-select/default.nix b/pkgs/development/python-modules/apricot-select/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.6.1";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-O/hy1D7pavFByeTEDkNZqmyl4wIq5DsqiqRrJJR7i9g=";
> +  };
> +

```suggestion
  postPatch = ''
    sed -i '/"nose"/d' setup.py
  '';
```

Let's patch out nose, it is [only used](https://github.com/search?q=repo%3Ajmschrei%2Fapricot%20nose&type=code) in tests.
