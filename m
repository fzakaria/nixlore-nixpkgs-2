From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 13:10:06 +0000
Message-ID: <215228.c1422576555@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#issuecomment-1422576555
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 08.02.23 14:06, Aaron Bieber wrote:
> ***@***.**** commented on this pull request.
>
> ------------------------------------------------------------------------
>
> In pkgs/development/python-modules/promnesia/default.nix
> <https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1100110414>:
>
>> +, mypy
> +, orgparse
> +, pytz
> +, setuptools
> +, setuptools-scm
> +, sqlcipher3
> +, tzlocal
> +, urlextract
> +, uvicorn
> +, uvloop
> +, watchfiles
> +, websockets
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "promnesia";
>
> It's both as far as I can tell - not sure how that changes the rules (if
> at all).. There is the command |promnesia|, but the configuration uses
> it as a library:
> https://github.com/karlicoss/promnesia/blob/master/src/promnesia/misc/config_example.py <https://github.com/karlicoss/promnesia/blob/master/src/promnesia/misc/config_example.py>
>
> Maybe it's both?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1100110414>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABAED32OPJ6V325VVMP7BLWWOK5TANCNFSM6AAAAAAUUVHGDM>.
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>

If it exposes some library front end it can stay in python-modules, but
you likely also want to expose it with `toPythonApplication` in
top-level/all-packages.nix.
