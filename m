From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Tue, 18 Aug 2020 18:08:33 +0000
Message-ID: <95689.rc472386656@nixpkgs.nixlore.dev>
In-Reply-To: <95689.patch.8db57d9df509@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev> <95689.patch.8db57d9df509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#discussion_r472386656
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1zj2p20blf4p071kcs86h2c9sc964x6sahff60gg7y4d2c0iq3rs";
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace requirements.txt --replace "python-magic==0.4.18" "python-magic"
> +    substituteInPlace requirements.txt --replace "urllib3==1.25.10" "urllib3"
> +    substituteInPlace setup.py --replace "setup_requires=[\"pipenv\"]" "setup_requires=[]"

```suggestion
    substituteInPlace setup.py --replace 'setup_requires=["pipenv"]' "setup_requires=[]"
```
