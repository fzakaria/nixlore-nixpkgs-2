From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gasp: init at 0.6.1
Date: Thu, 09 Jun 2022 22:40:42 +0000
Message-ID: <163633.rc894016843@nixpkgs.nixlore.dev>
In-Reply-To: <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
References: <163633@nixpkgs.nixlore.dev> <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163633#discussion_r894016843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gasp/default.nix b/pkgs/development/python-modules/gasp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [ tkinter pygame ];
> +  checkInputs = [ xvfb-run tkinter pygame ];
> +
> +  dontUsePythonRemoveTestsDir = true;
> +
> +  checkPhase = ''
> +    xvfb-run -s '-screen 0 800x600x24' ${python3.interpreter} tests/test_graphics.py

```suggestion
    xvfb-run -s '-screen 0 800x600x24' ${python.interpreter} tests/test_graphics.py
```
