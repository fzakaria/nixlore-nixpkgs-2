From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Thu, 08 Apr 2021 21:55:19 +0000
Message-ID: <118854.rc610140756@nixpkgs.nixlore.dev>
In-Reply-To: <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev> <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#discussion_r610140756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
> @@ -1,22 +1,476 @@
> [...]
> +    pythonModuleName = if name == "pyobjc-core" then "objc" else lib.removePrefix "pyobjc-framework-" name;
> +  in buildPythonPackage {
> +    pname = name;
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/${name}";
> +    propagatedBuildInputs = deps ++ lib.optional (!skipCoreDep) modules.pyobjc-core;
> +    buildInputs = frameworkInputs ++ buildInputs ++ [ libobjc frameworks.Foundation ];

```suggestion
    buildInputs = frameworkInputs ++ buildInputs ++ [ frameworks.Foundation ];
```
When I packaged it none of the packages depended on libobjc. I am pretty sure it needs to be added to the Frameworks itself to solve the compile errors.

Foundation is not required for all Packages but most so I think it is fine to just add it to everything.
