From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: use crossplane to test the output
Date: Thu, 02 Mar 2023 23:07:55 +0000
Message-ID: <219247.rc1123839155@nixpkgs.nixlore.dev>
In-Reply-To: <219247.rc1123826694@nixpkgs.nixlore.dev>
References: <219247@nixpkgs.nixlore.dev> <219247.rc1123826694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219247#discussion_r1123839155
X-GitHub-Login: RossComputerGuy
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

There's not, the only flags related to testing are the regular test (`-t`) and the test and dump config (`-T`).
