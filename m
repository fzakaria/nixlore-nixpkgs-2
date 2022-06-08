From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 18:50:59 +0000
Message-ID: <176152.rc892747038@nixpkgs.nixlore.dev>
In-Reply-To: <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892747038
X-GitHub-Login: Mindavi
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

Is this automatically passed through?
