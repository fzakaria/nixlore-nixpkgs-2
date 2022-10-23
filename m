From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add some Python 3.x packages
Date: Sun, 23 Oct 2022 12:55:59 +0000
Message-ID: <197288.rc1002706308@nixpkgs.nixlore.dev>
In-Reply-To: <197288.patch.c53f3cebb4bc@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev> <197288.patch.c53f3cebb4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288#discussion_r1002706308
X-GitHub-Login: risicle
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

What is the purpose of this? I don't see any self-references here.
