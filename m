From: "mou" <mou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: use yarn lockfile integrity field whenever possible
Date: Thu, 27 Jan 2022 16:47:10 +0000
Message-ID: <119522.rc793804033@nixpkgs.nixlore.dev>
In-Reply-To: <119522.patch.487aaa905f78@nixpkgs.nixlore.dev>
References: <119522@nixpkgs.nixlore.dev> <119522.patch.487aaa905f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119522#discussion_r793804033
X-GitHub-Login: mou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/internal/fixup_yarn_lock.js
> @@ -25,14 +25,14 @@ const result = []
> [...]
>  
>      if (arr !== null) {
>        const [_, url, shaOrRev] = arr
>  
>        const fileName = urlToName(url)
>  
> -      result.push(`  resolved "${fileName}#${shaOrRev}"`)
> +      result.push(`  resolved "${fileName}${shaOrRev ?? ''}"`)

@AmineChikhaoui this syntax (??) was introduced in Node 14.0, this change broke all builds with the preceding version. Node 12 is still maintenance release until April 2022. I would like to help and fix this issue, but i'm only one week into Nix and all the stuff.
