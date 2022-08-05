From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`msmtp/paths.patch`_doesn=E2=80=99t_fully_apply?=
Date: Fri, 05 Aug 2022 06:09:23 +0000
Message-ID: <185164.c1206079624@nixpkgs.nixlore.dev>
In-Reply-To: <185164@nixpkgs.nixlore.dev>
References: <185164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185164#issuecomment-1206079624
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of the changes from pkgs/applications/networking/msmtp/paths.patch don’t make it into the final msmtp package.

Nicely spotted.

I have a WIP PR that changes this to use resholve instead of the “dumb” substitution going on in here which not only means a lot less patching but it also makes the script more resilient to changes. As an example, the missing “which” is also caught by resholve.

I’ll push it over the weekend and ping you.
