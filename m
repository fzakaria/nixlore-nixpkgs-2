From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Tue, 31 May 2022 12:15:21 +0000
Message-ID: <168121.rc885561959@nixpkgs.nixlore.dev>
In-Reply-To: <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev> <168121.patch.b4bd4a30032b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#discussion_r885561959
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    src = fetchurl {
> +      url = "https://dl.nwjs.io/v${version}/nwjs-v${version}-linux-x64.tar.gz";
> +      sha256 = "sha256-LUs6wfQkpW8zH6WQOTcxSVOFGbQGtNg9EuiYGCsI3SQ=";
> +    };
> +  });
> +
> +
> +in (import ./node.nix {

did you try mkYarnPackage, it has a fetchyarndeps that works with FOD. It would prevent us from having this huge node-packages file.
everytime we commit more than 10000 lines, I feel bad for our future selves that will have to pay the consequences.
(if you are looking for an example, I think there is one in `hedgedoc`
