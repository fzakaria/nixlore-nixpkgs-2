From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdot: fix tests
Date: Tue, 29 Dec 2020 23:29:48 +0000
Message-ID: <107872.rc549886501@nixpkgs.nixlore.dev>
In-Reply-To: <107872.rc549761303@nixpkgs.nixlore.dev>
References: <107872@nixpkgs.nixlore.dev> <107872.rc549761303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107872#discussion_r549886501
X-GitHub-Login: r-k-b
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

ah neat, [that](https://github.com/NixOS/nixpkgs/compare/091fabd2e07e6f2efbfc9b389fa31f0839e51243..9a81e382c4a92ff517f390273665d3427bfc00b6) is better!
