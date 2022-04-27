From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 12:23:03 +0000
Message-ID: <170346.rc859733142@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc859201055@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc859201055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859733142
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

I use this in a project of mine actually 😅 . This is why I remember this syntax.

BTW, we can either lose comments and have a more compliant parser or have a non-compliant parser and have comments. I don't think the `requirements.txt` comments will be very useful here in `nixpkgs`, but this is my opinion.
