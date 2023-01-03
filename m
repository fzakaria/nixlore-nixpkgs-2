From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Tue, 03 Jan 2023 23:23:31 +0000
Message-ID: <208380.rc1061030771@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187229@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1061030771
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

Thank you, but I think I didn't explain my problem very well. I cannot get information in the `$src`, which are the paths to downloaded packages, so I could iterate on them. How can I get the list of downloaded packages in Nix?
