From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Thu, 03 Aug 2023 19:27:16 +0000
Message-ID: <245623.rc1283631084@nixpkgs.nixlore.dev>
In-Reply-To: <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.patch.465e05c0c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1283631084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -0,0 +1,84 @@
> [...]
> +    echo "$result"
> +}
> +
> +expectTree() {
> +    local fileset=$1
> +    local expectedTree=$2
> +    storePath=$(expectSuccess "toSource { root = ./.; fileset = $fileset; }" '.*' | crudeUnquoteJSON)
> +    actualTree=$(cd "$storePath"; find)

```suggestion
    actualTree=$(cd "$storePath"; find | sort)
```
