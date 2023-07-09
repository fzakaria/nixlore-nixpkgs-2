From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 17:20:11 +0000
Message-ID: <242135.rc1257516111@nixpkgs.nixlore.dev>
In-Reply-To: <242135.rc1257473737@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.rc1257473737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257516111
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/doc.py b/nixos/lib/test-driver/doc.py
> @@ -0,0 +1,63 @@
> +import ast
> +import sys
> +
> +"""
> +This program takes all the Machine class methods and prints its methods in
> +markdown-style. These can then be included in the NixOS test driver
> +documentation, which is then always in sync with the code.

It's ad hoc, yes. The existing tools for docstring-to-markdown generation partly didn't like that we're using new things (e.g. the `|` sum type combinator) and also generated too much which would need to be filtered. so i figured that this approach here is even simpler and very easy to customize.
