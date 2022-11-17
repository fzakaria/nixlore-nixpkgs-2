From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: ensure all derivations provide python modules
Date: Thu, 17 Nov 2022 21:48:03 +0000
Message-ID: <194205.rc1025766232@nixpkgs.nixlore.dev>
In-Reply-To: <194205.patch.24dd69bac00c@nixpkgs.nixlore.dev>
References: <194205@nixpkgs.nixlore.dev> <194205.patch.24dd69bac00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194205#discussion_r1025766232
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -0,0 +1,104 @@
> [...]
> +  inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy310 isPy311 isPy3k isPyPy pythonAtLeast pythonOlder;
> +  inherit buildPythonPackage buildPythonApplication;
> +  inherit fetchPypi;
> +  inherit hasPythonModule requiredPythonModules makePythonPath disabled disabledIf;
> +  inherit toPythonModule toPythonApplication;
> +  inherit buildSetupcfg;
> +
> +  python = toPythonModule python;

toPythonModule is probably discarding the splicing and that's why the fix is broken

Will test later
