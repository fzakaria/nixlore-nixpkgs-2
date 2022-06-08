From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 17:31:58 +0000
Message-ID: <176152.rc892674056@nixpkgs.nixlore.dev>
In-Reply-To: <176152.rc892622016@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.rc892622016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892674056
X-GitHub-Login: Ericson2314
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

I would call `setClangTarget` `needsTarget` and just it `0` or `1` based on the whether is clang in default.nix

Let's try to make sure all variables to substitute are defined to *something* at build time,
