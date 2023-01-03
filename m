From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] androidenv: Support deploying multiple packages in one derivation
Date: Tue, 03 Jan 2023 22:12:43 +0000
Message-ID: <208380.rc1060996984@nixpkgs.nixlore.dev>
In-Reply-To: <208380.rc1060187229@nixpkgs.nixlore.dev>
References: <208380@nixpkgs.nixlore.dev> <208380.rc1060187229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208380#discussion_r1060996984
X-GitHub-Login: SuperSandro2000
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

I think this is the best example how to do that I could find in the last 5 minutes https://github.com/NixOS/nixpkgs/blob/327790ade72ddb53c1824dff9bd47bce33ccb4cc/nixos/modules/services/networking/dnscache.nix#L11-L13
