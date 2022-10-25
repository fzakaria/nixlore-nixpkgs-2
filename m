From: "ppentchev" <ppentchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add some Python 3.x packages
Date: Tue, 25 Oct 2022 09:42:44 +0000
Message-ID: <197288.rc1004248280@nixpkgs.nixlore.dev>
In-Reply-To: <197288.rc1002706902@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev> <197288.rc1002706902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288#discussion_r1004248280
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfg_diag/default.nix b/pkgs/development/python-modules/cfg_diag/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      pytest
> +    ];
> +
> +    checkPhase = ''
> +      runHook preCheck
> +      PYTHONPATH="''${PYTHONPATH+''$PYTHONPATH:}$(pwd)/src" ${python.interpreter} -m pytest -v unit_tests
> +      runHook postCheck
> +    '';

Yeah, well, my bad, thanks a lot for pointing this out! The truth is, I did notice the comments about check actually being installCheck when looking at the source of the functions I was using, but I filed it as "yeah, need to look into that later" and did not quite grasp the meaning behind it. It does make a lot of sense.

And, TBH, I have absolutely no idea how I missed pytestCheckHook when looking at other Python packages :/

Thanks a lot, fixed all of these by using pytestCheckHook and removing the manual checkPhase overrides.
