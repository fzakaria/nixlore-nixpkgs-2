From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: unbreak by adding some more explicit dependencies
Date: Sun, 24 Apr 2022 19:39:24 +0000
Message-ID: <170106.rc857170200@nixpkgs.nixlore.dev>
In-Reply-To: <170106.rc857169827@nixpkgs.nixlore.dev>
References: <170106@nixpkgs.nixlore.dev> <170106.rc857169827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170106#discussion_r857170200
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -35,6 +35,8 @@ python3Packages.buildPythonApplication rec {
>      # See https://github.com/Flexget/Flexget/blob/master/requirements.in
>      APScheduler
>      beautifulsoup4
> +    click
> +    colorama

It's only a checkInputs dependency of loguru, not propagated. And we really shouldn't be rely on propagated deps for something that's directly imported by flexget, it's fragile as shown by precisely this PR.

Without the explicit colorama dep:
```
$ /nix/store/pai4jg9cpb2ghjb0s432nl4qbmbgwqji-flexget-3.3.8/bin/flexget daemon start
Traceback (most recent call last):
  File "/nix/store/pai4jg9cpb2ghjb0s432nl4qbmbgwqji-flexget-3.3.8/bin/.flexget-wrapped", line 6, in <module>
    from flexget import main
  File "/nix/store/pai4jg9cpb2ghjb0s432nl4qbmbgwqji-flexget-3.3.8/lib/python3.9/site-packages/flexget/__init__.py", line 10, in <module>
    from flexget import log  # noqa
  File "/nix/store/pai4jg9cpb2ghjb0s432nl4qbmbgwqji-flexget-3.3.8/lib/python3.9/site-packages/flexget/log.py", line 15, in <module>
    import colorama
ModuleNotFoundError: No module named 'colorama'
```
