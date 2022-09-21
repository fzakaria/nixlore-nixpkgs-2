From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 06:23:48 +0000
Message-ID: <192041.rc976078976@nixpkgs.nixlore.dev>
In-Reply-To: <192041.rc975796594@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.rc975796594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r976078976
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/update.py b/pkgs/tools/games/minecraft/optifine/update.py
> @@ -0,0 +1,63 @@
> [...]
> +import json
> +import os.path
> +import re
> +import requests
> +import subprocess
> +
> +def nix_prefetch_sha256(name):
> +    return subprocess.run(['nix-prefetch-url', '--type', 'sha256', 'https://optifine.net/download?f=' + name], capture_output=True, text=True).stdout.strip()

Should be OK now.
