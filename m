From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] npmHooks: Use concatTo for improved structuredAttrs handling
Date: Sun, 13 Dec 2026 00:32:31 +0000
Message-ID: <487096.rc4901468967@nixpkgs.nixlore.dev>
In-Reply-To: <487096.rc4901355891@nixpkgs.nixlore.dev>
References: <487096@nixpkgs.nixlore.dev> <487096.rc4901355891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487096#discussion_r4901468967
X-GitHub-Login: RossSmyth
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

Good catch
