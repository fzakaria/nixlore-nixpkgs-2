From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 17:14:40 +0000
Message-ID: <176152.rc892654469@nixpkgs.nixlore.dev>
In-Reply-To: <176152.rc892099034@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.rc892099034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892654469
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -170,6 +160,10 @@ if [ "$dontLink" != 1 ]; then
>      export NIX_LINK_TYPE_@suffixSalt@=$linkType
>  fi
>  
> +if [ "$setClangTarget" == 1 ]; then
> +    extraAfter+=(-target $clangTarget)

:man_facepalming: great catch. I'll actually remove the old bit in the next push.
