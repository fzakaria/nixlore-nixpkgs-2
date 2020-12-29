From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Tue, 29 Dec 2020 16:11:01 +0000
Message-ID: <107872.rc549761303@nixpkgs.nixlore.dev>
In-Reply-To: <107872.patch.6d355e44f827@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev> <107872.patch.6d355e44f827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#discussion_r549761303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -13,7 +13,18 @@ buildPythonPackage rec {
> [...]
> +  checkPhase = ''
> +    cat >test-runner <<EOF
> +    #!/bin/sh
> +
> +    ${python.pythonForBuild.interpreter} nix_run_setup test
> +    EOF
> +    chmod +x test-runner
> +    xvfb-run -s '-screen 0 800x600x24' ./test-runner

```suggestion
    xvfb-run -s '-screen 0 800x600x24' ${python.pythonForBuild.interpreter} nix_run_setup test
```

Can we just run it like this? Can we use python3?
