From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ruamel-base: add pythonNamespaces to remove nspkg.pth file
Date: Tue, 22 Aug 2023 21:02:40 +0000
Message-ID: <250830.r1590334991@nixpkgs.nixlore.dev>
In-Reply-To: <250830@nixpkgs.nixlore.dev>
References: <250830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250830#pullrequestreview-1590334991
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for doing this! I had no idea that the `pythonNamespaces` option does exactly what is needed here. Tangentially, it will make updating Sphinx so much easier.

Only `ruamel-base` needs this, which you can verify by looking inside the `sitePackages` directory of the built derivation. `ruamel-yaml` was updated to use implicit namespaces, and `ruamel-yaml-clib` doesn't seem to have a namespace inside of its output.
