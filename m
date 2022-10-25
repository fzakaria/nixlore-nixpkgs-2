From: "ppentchev" <ppentchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add some Python 3.x packages
Date: Tue, 25 Oct 2022 09:40:47 +0000
Message-ID: <197288.rc1004246184@nixpkgs.nixlore.dev>
In-Reply-To: <197288.rc1002706308@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev> <197288.rc1002706308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288#discussion_r1004246184
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfg_diag/default.nix b/pkgs/development/python-modules/cfg_diag/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    checkPhase = ''
> +      runHook preCheck
> +      PYTHONPATH="''${PYTHONPATH+''$PYTHONPATH:}$(pwd)/src" ${python.interpreter} -m pytest -v unit_tests
> +      runHook postCheck
> +    '';
> +  };
> +in
> +cfg_diag

This was mainly a leftover of my confusion about checking the installed package vs running the unit tests on the source; see below. Thanks for catching this, fixed by removing it.
