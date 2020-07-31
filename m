From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Fri, 31 Jul 2020 22:29:27 +0000
Message-ID: <94179.rc463872532@nixpkgs.nixlore.dev>
In-Reply-To: <94179.rc462816204@nixpkgs.nixlore.dev>
References: <94179@nixpkgs.nixlore.dev> <94179.rc462816204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179#discussion_r463872532
X-GitHub-Login: jonringer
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

I'm also not a big fan of, "disable failing tests". Generally we should be only disabling tests that don't work well in a sandbox. Test failures maybe indicative that the package isn't fully usable.
