From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 19:18:50 +0000
Message-ID: <176152.rc892771776@nixpkgs.nixlore.dev>
In-Reply-To: <176152.rc892747038@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.rc892747038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892771776
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -38,35 +39,23 @@ nParams=${#params[@]}
> [...]
> +
> +    case "$p" in
> +        -[cSEM] | -MM) dontLink=1 ;;
> +        -cc1) cc1=1 ;;
> +        -nostdinc) cInclude=0 cxxInclude=0 ;;
> +        -nostdinc++) cxxInclude=0 ;;
> +        -nostdlib) cxxLibrary=0 ;;
> +        -target|--target=*) needsTarget=0;;

Yep params comes from https://github.com/NixOS/nixpkgs/pull/176152/files#diff-5b214d4b19e3f1e9146a43659772fb2e7a5830badc02d53087ea62f5f5860b93R34
and params is maybe reset in the NIX_ENFORCE_PURITY if branch, but that basically filters out any -I/-L/-isystem args that `badPath` doesn't like from params. similar happens for march/mtune=native filtering.

So in the end ${params[@]} ends up with the params provided by the caller possibly without any impure paths or mtune/march flags, here https://github.com/NixOS/nixpkgs/pull/176152/files#diff-5b214d4b19e3f1e9146a43659772fb2e7a5830badc02d53087ea62f5f5860b93R200
