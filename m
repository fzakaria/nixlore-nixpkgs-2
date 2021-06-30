From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 00:56:36 +0000
Message-ID: <127736.rc661056936@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659186931@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659186931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661056936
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

Shellcheck tells you exactly in which cases you need quotes. It will complain about it everytime. We do not need to add this.
