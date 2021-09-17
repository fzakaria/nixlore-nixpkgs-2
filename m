From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.me-cleaner: move to python-modules
Date: Fri, 17 Sep 2021 14:38:47 +0000
Message-ID: <138176.rc711115050@nixpkgs.nixlore.dev>
In-Reply-To: <138176.rc710448506@nixpkgs.nixlore.dev>
References: <138176@nixpkgs.nixlore.dev> <138176.rc710448506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138176#discussion_r711115050
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/me_cleaner/default.nix b/pkgs/development/python-modules/me_cleaner/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, fetchFromGitHub
> +, buildPythonPackage
> +, installShellFiles
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "me_cleaner";

> change "me_cleaner" to "me-cleaner"

Done. :)

> Please add `pythonImportsCheck`.

I just learned of the pythonImportsCheck existence and to my understanding it would try to import the python modules shipped by itself to see if this already causes breakage.

The me_cleaner.py is "just" a script (that is placed in .../bin/). And there are no importable modules provided.

Output something like `find $out -type f` would produce:
```
/share/man/man1/me_cleaner.1.gz
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/WHEEL
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/direct_url.json
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/REQUESTED
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/top_level.txt
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/COPYING
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/METADATA
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/INSTALLER
/lib/python3.9/site-packages/me_cleaner-1.2.dist-info/RECORD
/nix-support/propagated-build-inputs
/bin/.me_cleaner.py-wrapped
/bin/me_cleaner.py
```

Should I attempt to import the script itself?
