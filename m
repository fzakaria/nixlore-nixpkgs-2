From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sso-cli: wrap with xdg-utils
Date: Wed, 13 Jul 2022 04:40:06 +0000
Message-ID: <181089.rc919640372@nixpkgs.nixlore.dev>
In-Reply-To: <181089.rc919369777@nixpkgs.nixlore.dev>
References: <181089@nixpkgs.nixlore.dev> <181089.rc919369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181089#discussion_r919640372
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-sso-cli/default.nix b/pkgs/tools/admin/aws-sso-cli/default.nix
> @@ -1,25 +1,33 @@
> [...]
> -      homepage = "https://github.com/synfinatic/aws-sso-cli";
> -      description = "AWS SSO CLI is a secure replacement for using the aws configure sso wizard";
> -      license = licenses.gpl3Plus;
> -      maintainers = with maintainers; [ devusb ];
> -      mainProgram = "aws-sso";
> -    };
> +  postInstall = ''
> +    makeWrapper $out/bin/cmd $out/bin/aws-sso \

Could you explain your concern in more details? I mean the wrapper with the proper name is there and it executes the binary setting the required PATH variable, why does the binary name matter? `makeWrapper` renames the binary anyway, doesn't it? 🤔
