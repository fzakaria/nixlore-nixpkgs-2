From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 16:57:24 +0000
Message-ID: <176152.rc892636668@nixpkgs.nixlore.dev>
In-Reply-To: <176152.rc892099034@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.rc892099034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892636668
X-GitHub-Login: Mindavi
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

I meant before this PR. We want to _replace_ the old target call with a new one, and I'm confused why it's not as a removed line in the diff.
