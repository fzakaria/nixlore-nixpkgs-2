From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Fri, 04 Aug 2023 02:15:13 +0000
Message-ID: <246963.rc1283902630@nixpkgs.nixlore.dev>
In-Reply-To: <246963.rc1283324197@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev> <246963.rc1283324197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#discussion_r1283902630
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

I thought about it a bit more and like the idea of hardcoding the path in the function. I had to keep `ninja` also in propagatedBuildInputs because some users of this package do expect ninja to just be in PATH.
