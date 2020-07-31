From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Fri, 31 Jul 2020 22:27:38 +0000
Message-ID: <94179.rc463872129@nixpkgs.nixlore.dev>
In-Reply-To: <94179.rc462816204@nixpkgs.nixlore.dev>
References: <94179@nixpkgs.nixlore.dev> <94179.rc462816204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179#discussion_r463872129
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

disabledTests relate to filtering the test names. 

You should be able to use bash expansion as well, but I haven't used this with pytestFlagsArray:
```
"--ignore=COT/disks/tests/test_{vmdk,qcow2,raw,iso}.py"
```
