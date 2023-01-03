From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Tue, 03 Jan 2023 23:27:12 +0000
Message-ID: <208380.rc1061032308@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187229@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1061032308
X-GitHub-Login: Artturin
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

src is for a single src
use srcs (which takes a list) and it should work without unpackPhase ( with some further tweaking in installPhase) probably
https://github.com/NixOS/nixpkgs/blob/39bc9634f64232e817ddc910f5b683c146f2b454/pkgs/stdenv/generic/setup.sh#L923-L926


or maybe im not understanding something
