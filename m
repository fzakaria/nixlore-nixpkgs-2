From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Package.mergedb: init at 0.1.1
Date: Tue, 05 Apr 2022 20:39:45 +0000
Message-ID: <167236.rc843243397@nixpkgs.nixlore.dev>
In-Reply-To: <167236.patch.f0b94551bc08@nixpkgs.nixlore.dev>
References: <167236@nixpkgs.nixlore.dev> <167236.patch.f0b94551bc08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167236#discussion_r843243397
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mergedb/default.nix b/pkgs/development/python-modules/mergedb/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ git python3Packages.setuptools ];
> +  propagatedBuildInputs = with python3Packages; [
> +    setuptools
> +    setuptools-scm
> +    pyyaml
> +    colorama
> +    jinja2
> +  ];

`setuptools` and its friends are usually not runtime dependencies.

```suggestion
  propagatedBuildInputs = [
    pyyaml
    colorama
    jinja2
  ];

```
