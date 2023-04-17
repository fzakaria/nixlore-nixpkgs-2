From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Mon, 17 Apr 2023 03:14:06 +0000
Message-ID: <194908.rc1168117641@nixpkgs.nixlore.dev>
In-Reply-To: <194908.rc1168017492@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.rc1168017492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1168117641
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -127,12 +130,12 @@ async def check_changes(package: Dict, worktree: str, update_info: str):
>  
>          if 'newVersion' not in changes[0]:
>              attr_path = changes[0]['attrPath']
> -            obtain_new_version_process = await check_subprocess('nix-instantiate', '--expr', f'with import ./. {{}}; lib.getVersion {attr_path}', '--eval', '--strict', '--json', stdout=asyncio.subprocess.PIPE, stderr=asyncio.subprocess.PIPE, cwd=worktree)
> -            changes[0]['newVersion'] = json.loads((await obtain_new_version_process.stdout.read()).decode('utf-8'))
> +            obtain_new_version_output = await check_subprocess_outputs('nix-instantiate', '--expr', f'with import ./. {{}}; lib.getVersion {attr_path}', '--eval', '--strict', '--json', stdout=asyncio.subprocess.PIPE, stderr=asyncio.subprocess.PIPE, cwd=worktree)

Fixed :+1:
