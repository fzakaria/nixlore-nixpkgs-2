From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.logica: init at 1.3.13
Date: Sun, 02 May 2021 11:25:00 +0000
Message-ID: <121469.rc624678402@nixpkgs.nixlore.dev>
In-Reply-To: <121469.r649906060@nixpkgs.nixlore.dev>
References: <121469@nixpkgs.nixlore.dev> <121469.r649906060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121469#discussion_r624678402
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "72c764fa5c20ee280af7386e739be2430c67832da59f12aa458bdca491866de1";
> +  };
> +
> +  # PyPI tarball doesn't ship README.md
> +  postPatch = ''
> +    touch logica/README.md
> +  '';
> +

```suggestion

  checkPhase = ''
    ${python.interpreter} run_all_tests.py
  '';
```
