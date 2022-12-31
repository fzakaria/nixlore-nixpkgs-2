From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Sat, 31 Dec 2022 16:26:35 +0000
Message-ID: <208380.rc1059661079@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1059526018@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1059526018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1059661079
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,59 @@
> [...]
> +  unpackPhase = ''
> +    buildDir=$PWD
> +    i=0
> +    for srcArchive in $src; do
> +      extractedZip="extractedzip-$i"
> +      i=$(($i+1))
> +      cd $buildDir
> +      mkdir $extractedZip

Not sure what you asked for, but here it's https://github.com/NixOS/nixpkgs/commit/bceccb7f707c0b0cfba7288cfcb11c4832ac1272
