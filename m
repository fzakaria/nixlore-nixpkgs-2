From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Wed, 04 Jan 2023 00:24:07 +0000
Message-ID: <208380.rc1061052557@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187229@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1061052557
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,58 @@
> [...]
> +    for srcArchive in $src; do
> +      extractedZip="extractedzip-$i"
> +      i=$((i+1))
> +      cd "$buildDir"
> +      mkdir "$extractedZip"
> +      cd "$extractedZip"
> +      unpackFile "$srcArchive"
> +    done

Thanks @Artturin, apparently the block you mentioned that iterates on `$srcs` is in `unpackPhase`, which I didn't use! I used `unpackFile` because I needed to have control on the directories that it extracts the packages. Am I missing something here?! Also I remember I couldn't make it work with `$srcs`, however, this solution with `$src` definitely works as expected. Therefore, I'll resolve this conversation.
