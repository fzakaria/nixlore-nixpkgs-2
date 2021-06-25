From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Fri, 25 Jun 2021 20:42:04 +0000
Message-ID: <127736.rc659025754@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.60f0daf072a5@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.60f0daf072a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659025754
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
> @@ -6,16 +6,16 @@ preFixupHooks+=(_moveToShare)
>  
>  _moveToShare() {
>      forceShare=${forceShare:=man doc info}
> -    if [ -z "$forceShare" -o -z "$out" ]; then return; fi
> +    if [ -z "$forceShare" ] || [ -z "$out" ]; then return; fi

```suggestion
    if [[ -z "$forceShare" || -z "$out" ]]; then return; fi
```
In general, I think we should use the `[[ ]]` bash tests everywhere. They allow that kind of simplified construct, and are also less vulnerable to unescaped variables.
