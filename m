From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdktf-cli: init at 0.0.19
Date: Fri, 16 Oct 2020 01:06:40 +0000
Message-ID: <99602.rc505952981@nixpkgs.nixlore.dev>
In-Reply-To: <99602.rc505615220@nixpkgs.nixlore.dev>
References: <99602@nixpkgs.nixlore.dev> <99602.rc505615220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99602#discussion_r505952981
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -17,6 +17,7 @@
>  , "bower2nix"
>  , "browserify"
>  , "castnow"
> +, {"cdktf-cli": "next"}

I believe it's better to stick with proper releases in this case, considering that [cdktf publish releases on a frequent basis][1]. For packages that do use unstable versions, it's typically the case that the upstream doesn't have a release or have ceased to publish one. It's also going to be harder to maintain unstable releases for packages in `nodePackages` because they all have to be upgraded at once.

[1]: https://github.com/hashicorp/terraform-cdk/releases
