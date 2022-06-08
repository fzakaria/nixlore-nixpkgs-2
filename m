From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 18:15:08 +0000
Message-ID: <176152.rc892715630@nixpkgs.nixlore.dev>
In-Reply-To: <176152.rc892622016@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.rc892622016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892715630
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

:+1:, also just read from https://nixos.org/manual/nixpkgs/stable/#fun-substituteAll that unknown @ vars are left as is so wouldn't work the way I laid it out in the snippet above.
