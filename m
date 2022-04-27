From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 12:16:30 +0000
Message-ID: <170346.rc859724559@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc859201055@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc859201055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859724559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps-hook.py b/pkgs/development/interpreters/python/hooks/fix-python-deps-hook.py
> @@ -0,0 +1,59 @@
> [...]
> +    if debug:
> +        print(f"fixPythonDepsHook:", *args, file=sys.stderr)
> +
> +
> +def fix_deps(requirements_txt):
> +    with NamedTemporaryFile(mode="w") as tmp:
> +        with open(requirements_txt, mode="r") as f:
> +            for line in f.readlines():

I don't think I have seen that in the wild, yet. Its fine if we just throw an error in this case.
