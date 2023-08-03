From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Thu, 03 Aug 2023 14:56:20 +0000
Message-ID: <246963.rc1283330271@nixpkgs.nixlore.dev>
In-Reply-To: <246963.rc1283324197@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev> <246963.rc1283324197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#discussion_r1283330271
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ninja/stub/ninja/__init__.py b/pkgs/development/python-modules/ninja/stub/ninja/__init__.py
> @@ -0,0 +1,8 @@
> +import subprocess
> +import sys
> +
> +def _program(name, args):
> +    return subprocess.call([name] + args, close_fds=False)
> +
> +def ninja():
> +    raise SystemExit(_program('ninja', sys.argv[1:]))

I'm a little out of my depth with this. With normal derivations, I'm under impression that including in `buildInputs` is preferred since it's structured (maybe helps with cross too?) and will be added to PATH. With Python derivations, I don't know how it works exactly, but I had to add it to propagatedBuildInputs to achieve the same effect. What's the difference between doing that and hardcoding?
