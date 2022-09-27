From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: make package name, pname and old version available to the update script
Date: Tue, 27 Sep 2022 01:04:04 +0000
Message-ID: <193126.rc980633954@nixpkgs.nixlore.dev>
In-Reply-To: <193126.patch.1f239257c536@nixpkgs.nixlore.dev>
References: <193126@nixpkgs.nixlore.dev> <193126.patch.1f239257c536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193126#discussion_r980633954
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -52,7 +52,16 @@ async def run_update_script(nixpkgs_root: str, merge_lock: asyncio.Lock, temp_di
> [...]
> +            f"UPDATE_NIX_NAME={package['name']}",
> +            f"UPDATE_NIX_PNAME={package['pname']}",
> +            f"UPDATE_NIX_OLD_VERSION={package['oldVersion']}",
> +            f"UPDATE_NIX_ATTR_PATH={package['attrPath']}",
> +            *update_script_command,
> +            stdout=asyncio.subprocess.PIPE,
> +            stderr=asyncio.subprocess.PIPE,
> +            cwd=worktree)

The black formatting tool will want this change:

```suggestion
            cwd=worktree,
        )
```
