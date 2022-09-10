From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Sat, 10 Sep 2022 15:25:38 +0000
Message-ID: <190083.rc967667103@nixpkgs.nixlore.dev>
In-Reply-To: <190083.patch.0e96d5e80ccc@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev> <190083.patch.0e96d5e80ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#discussion_r967667103
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -0,0 +1,133 @@
> +from urllib.parse import quote
> +import json
> +import subprocess as sub
> +import os
> +import sys
> +from typing import Generator, Any, Literal
> +
> +debug: bool = True if os.environ.get("DEBUG", False) else False

I like the usage of argparse: it allows to self document the usage of the script.
