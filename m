From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] npmHooks: Use concatTo for improved structuredAttrs handling
Date: Sun, 13 Dec 2026 00:00:08 +0000
Message-ID: <487096.rc4901355891@nixpkgs.nixlore.dev>
In-Reply-To: <487096.patch.810fb874d7ed@nixpkgs.nixlore.dev>
References: <487096@nixpkgs.nixlore.dev> <487096.patch.810fb874d7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487096#discussion_r4901355891
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -138,7 +141,10 @@ npmConfigHook() {
>  
>      patchShebangs node_modules
>  
> -    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
> +    local -a rebuildFlagsArray
> +    concatTo rebuildFlagsArray npmRebuildFlagsArray npmFlags npmCiFlagsArray

this drops `npmRebuildFlags` and `npmFlagsArray`, which several packages rely on to skip install scripts
```suggestion
    concatTo rebuildFlagsArray npmRebuildFlags npmRebuildFlagsArray npmFlags npmFlagsArray
```
