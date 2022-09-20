From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Tue, 20 Sep 2022 20:42:35 +0000
Message-ID: <192041.rc975796594@nixpkgs.nixlore.dev>
In-Reply-To: <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r975796594
X-GitHub-Login: IvarWithoutBones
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

Should probably include `nix` in the shell so that `nix-prefetch-url` will always be available. Pure shells would break otherwise.
