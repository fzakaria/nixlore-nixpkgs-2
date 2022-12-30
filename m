From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Fri, 30 Dec 2022 21:32:22 +0000
Message-ID: <208380.rc1059524774@nixpkgs.nixlore.dev>
In-Reply-To: <208380.patch.8ca4470a5e72@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.patch.8ca4470a5e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1059524774
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
> @@ -0,0 +1,59 @@
> [...]
> +  preferLocalBuild = true;
> +
> +  unpackPhase = ''
> +    buildDir=$PWD
> +    i=0
> +    for srcArchive in $src; do
> +      extractedZip="extractedzip-$i"
> +      i=$(($i+1))

i=$((i+1))
