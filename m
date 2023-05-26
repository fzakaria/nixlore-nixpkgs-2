From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Fri, 26 May 2023 19:26:37 +0000
Message-ID: <234070.rc1207240859@nixpkgs.nixlore.dev>
In-Reply-To: <234070.patch.de0c11241f8a@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.patch.de0c11241f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1207240859
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/filesystem.sh b/lib/tests/filesystem.sh
> @@ -38,11 +38,15 @@ mkfifo fifo
>  checkPathType() {
>      local path=$1
>      local expectedPathType=$2
> -    local actualPathType=$(nix-instantiate --eval --strict --json 2>&1 \
> +    local result
> +    stderr=$(mktemp)

This file should be cleaned up, because the tests should run cleanly outside the sandbox. Maybe you could put it in the `$work` directory?
