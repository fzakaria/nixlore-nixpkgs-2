From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] File set combinators base: `lib.fileset.toSource`
Date: Fri, 04 Aug 2023 21:34:51 +0000
Message-ID: <245623.rc1284863843@nixpkgs.nixlore.dev>
In-Reply-To: <245623.rc1283631084@nixpkgs.nixlore.dev>
References: <245623@nixpkgs.nixlore.dev> <245623.rc1283631084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245623#discussion_r1284863843
X-GitHub-Login: infinisil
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

Now done in https://github.com/NixOS/nixpkgs/pull/245623/commits/3020c8bfa45b012b253809163d7af003cb509364
