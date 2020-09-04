From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.aioitertools: init at 0.7.0
Date: Fri, 04 Sep 2020 14:53:46 +0000
Message-ID: <95828.rc483669698@nixpkgs.nixlore.dev>
In-Reply-To: <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev> <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828#discussion_r483669698
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];
> +
> +  checkPhase = ''
> +    python -m aioitertools.tests
> +  '';

to support alt interpreters like pypy
```suggestion
  checkPhase = ''
    ${python.interpreter} -m aioitertools.tests
  '';
```
