From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: use crossplane to test the output
Date: Fri, 03 Mar 2023 00:46:42 +0000
Message-ID: <219247.rc1123921873@nixpkgs.nixlore.dev>
In-Reply-To: <219247.rc1123826694@nixpkgs.nixlore.dev>
References: <219247@nixpkgs.nixlore.dev> <219247.rc1123826694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219247#discussion_r1123921873
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -225,11 +225,12 @@ let
> [...]
>      passAsFile = [ "text" ];
> -    nativeBuildInputs = [ gixy ];
> +    nativeBuildInputs = [ gixy nginx ];
>    } /* sh */ ''
>      # nginx-config-formatter has an error - https://github.com/1connect/nginx-config-formatter/issues/16
>      awk -f ${awkFormatNginx} "$textPath" | sed '/^\s*$/d' > $out
>      gixy $out
> +    nginx -c $out -e /dev/null -t

Well, nginx checks it. But `crossplane` doesn't though (maybe should make an upstream issue about that?)
