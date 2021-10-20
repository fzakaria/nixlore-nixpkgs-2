From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.howdoi: 2.0.17 -> 2.0.19
Date: Wed, 20 Oct 2021 07:04:55 +0000
Message-ID: <142238.c947387007@nixpkgs.nixlore.dev>
In-Reply-To: <142238@nixpkgs.nixlore.dev>
References: <142238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142238#issuecomment-947387007
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine, but is not usable:
```
[nix-shell:~/.cache/nixpkgs-review/pr-142238]$ howdoi use howdoi
Traceback (most recent call last):
  File "/nix/store/iana2wcap623yjb8jpm3mq5mkmv7vnvd-python3.9-pyquery-1.4.3/lib/python3.9/site-packages/pyquery/__init__.py", line 8, in <module>
    import webob
ModuleNotFoundError: No module named 'webob'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/38h7vzv06mlriy5sfm03qf7cb45dc4jp-python3.8-howdoi-2.0.19/bin/.howdoi-wrapped", line 6, in <module>
    from howdoi.howdoi import command_line_runner
  File "/nix/store/iszfii8y5d4q0sfby6v289yr7m0r2a97-python3.9-howdoi-2.0.19/lib/python3.9/site-packages/howdoi/howdoi.py", line 40, in <module>
    from pyquery import PyQuery as pq
  File "/nix/store/iana2wcap623yjb8jpm3mq5mkmv7vnvd-python3.9-pyquery-1.4.3/lib/python3.9/site-packages/pyquery/__init__.py", line 11, in <module>
    from .pyquery import PyQuery
  File "/nix/store/iana2wcap623yjb8jpm3mq5mkmv7vnvd-python3.9-pyquery-1.4.3/lib/python3.9/site-packages/pyquery/pyquery.py", line 9, in <module>
    from lxml import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/162fc0n0xpg6xlrqvdscxpgzxim8rzzs-python3.9-lxml-4.6.3/lib/python3.9/site-packages/lxml/__init__.py)
```
