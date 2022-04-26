From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 22:38:04 +0000
Message-ID: <170346.rc859201055@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859201055
X-GitHub-Login: thiagokokada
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

This approach of parsing line by line will not work in one case, that is when someone uses `\` to continue to the next line. Like
```
abc\
 >=8,<9
```
Parsing the whole file should still work, but I decided to parse it line by line first to not lose any information (like comments).

Well, think we will sacrifice the comments for correctness, though.
