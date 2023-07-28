From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move wagtail out of the python package set
Date: Fri, 28 Jul 2023 08:49:00 +0000
Message-ID: <245552.c1655301639@nixpkgs.nixlore.dev>
In-Reply-To: <245552@nixpkgs.nixlore.dev>
References: <245552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245552#issuecomment-1655301639
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wagtail is not meant to be used as a standalone application, but is used as a library for other projects to use its CMS capabilities (see [the docs](https://docs.wagtail.org/en/stable/topics/pages.html) for more information). It can probably be used as a standalone application, which would be a bit like using a standalone Wordpress without any customization, but I don’t think anyone would use it as-is, except maybe for trying out the product.

If you check [the exposed `wagtail` entrypoint](https://github.com/wagtail/wagtail/blob/39a723f9d1e585100a10054686835847b54198a6/wagtail/bin/wagtail.py#L398), you’ll see the only exposed command is a `start` project, allowing you to create a new Django project with dependencies on Wagtail.

So I don’t think Wagtail should be packaged as a Python application (but maybe I’m missing something).
