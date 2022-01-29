From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 29 Jan 2022 02:54:06 +0000
Message-ID: <156188.rc794988835@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790328423@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r794988835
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

> is a much more extraordinary case that isn't relevant here

I already got this once into master and unstable for 3 weeks and no one noticed that the checkInput poluted the environment and the package ended up being empty. 🙃

> A package that accidentally depends on itself if it weren't overridden would cause infinite recursion on evaluation, no?

For nix they are two different packages but for python not and we currently do not have any safeguard for this.

> Gotcha, well it sucks that this was apparently done without any alternatives proposed

Limitation of python which cannot easily and universally overcome.

> Is any of this policy documented somewhere?

IDK, probably not.
