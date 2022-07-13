From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sso-cli: wrap with xdg-utils
Date: Wed, 13 Jul 2022 12:30:48 +0000
Message-ID: <181089.rc920020559@nixpkgs.nixlore.dev>
In-Reply-To: <181089.rc919369777@nixpkgs.nixlore.dev>
References: <181089@nixpkgs.nixlore.dev> <181089.rc919369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181089#discussion_r920020559
X-GitHub-Login: devusb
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

When done with makeWrapper it looks like you still end up with a `cmd` binary in your PATH in addition to `aws-sso`. Looks like if you do `mv` from `cmd` to `aws-sso` first and then use `wrapProgram` instead of `makeWrapper` you will get the result you're looking for.
