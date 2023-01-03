From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Tue, 03 Jan 2023 23:36:56 +0000
Message-ID: <208380.rc1061035968@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187229@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1061035968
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

> How can I get the list of downloaded packages in Nix

what exactly is the output you want? i think structuredAttrs will be useful here but its not in the master branch yet https://github.com/NixOS/nixpkgs/pull/175649 because then the `packages` could be passed to the builder in json

for now i think this can be left as is as long as it works
