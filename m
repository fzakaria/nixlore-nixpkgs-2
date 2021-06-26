From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 26 Jun 2021 16:16:14 +0000
Message-ID: <127736.rc659186931@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.60f0daf072a5@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.60f0daf072a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659186931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
> @@ -6,18 +6,17 @@ preFixupHooks+=(_moveToShare)
>  
>  _moveToShare() {
>      forceShare=${forceShare:=man doc info}
> -    if [ -z "$forceShare" -o -z "$out" ]; then return; fi
> +    if [[ -z "$forceShare" || -z "$out" ]]; then return; fi

```suggestion
    if [[ -z $forceShare || -z $out ]]; then return; fi
```
