From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Tue, 25 Jan 2022 19:40:10 +0000
Message-ID: <156188.rc792058787@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790328423@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r792058787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -22,9 +23,16 @@
> [...]
> +  wtforms2 = wtforms.overridePythonAttrs (old: rec {
> +    version = "2.3.3";
> +    src = old.src.override {
> +      inherit version;
> +      sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
> +    };
> +    doCheck = false;
> +  });

> so what is the recommended way of updating python packages, if new versions are required?

There is none. We search for patches and break and mark broken what is considered less useful or try to move none library packages out of pythonPackages because there we can do whatever we want.

> A working package with minor caveats to be aware of still beats an entirely broken one.

The problem is that the breakages are silent and you notice three weeks later than one package is empty and still behaves like it was installed because a dependency draw in the same package in another version.

> It would honestly have made more sense to just override wtforms locally in the pgadmin4 derivation. AFAICT it's primarily a program (which makes it a "leaf package" @symphorien is referring to above), so doing so is unlikely to cause issues or conflicts in most closures.

Yeah, we can do that. That should be no problem.
