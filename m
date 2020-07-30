From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Thu, 30 Jul 2020 14:38:16 +0000
Message-ID: <94179.rc463045052@nixpkgs.nixlore.dev>
In-Reply-To: <94179.rc462816204@nixpkgs.nixlore.dev>
References: <94179@nixpkgs.nixlore.dev> <94179.rc462816204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179#discussion_r463045052
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  checkInputs = [ mock pytest ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # ignore files containing failing tests
> +    pytest \
> +      --ignore=COT/commands/tests/test_add_disk.py \

Ah, did not see that, though I did see some custom implementations (e.g. `skipTests`, etc)
I will see if this works.
