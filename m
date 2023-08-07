From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Mon, 07 Aug 2023 07:11:46 +0000
Message-ID: <246963.rc1285465136@nixpkgs.nixlore.dev>
In-Reply-To: <246963.rc1283324197@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev> <246963.rc1283324197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#discussion_r1285465136
X-GitHub-Login: FRidh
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

With regular derivations we do not need to explicitly hardcode because references get compiled in. With Python that does not happen so we need to explicitly hardcode.
