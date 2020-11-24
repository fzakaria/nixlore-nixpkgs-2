From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminator: 1.92 -> 2.1.0
Date: Tue, 24 Nov 2020 23:17:31 +0000
Message-ID: <100472.rc529992353@nixpkgs.nixlore.dev>
In-Reply-To: <100472.patch.a0e2df27c944@nixpkgs.nixlore.dev>
References: <100472@nixpkgs.nixlore.dev> <100472.patch.a0e2df27c944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100472#discussion_r529992353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/terminator/default.nix b/pkgs/applications/terminal-emulators/terminator/default.nix
> @@ -47,18 +54,15 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  # TODO: Fix this; the normal check segfaults
>    checkPhase = ''
> -    runHook preCheck
> -
> -    ./run_tests
> -
> -    runHook postCheck
> +    xvfb-run -a python setup.py test

Please don't use python directly.
