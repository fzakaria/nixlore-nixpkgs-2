From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/tomcat:_configure_default_group_and_fix_b?= =?utf-8?q?roken_default_package_=E2=80=A6?=
Date: Sat, 12 Mar 2022 12:24:16 +0000
Message-ID: <163716.rc825293933@nixpkgs.nixlore.dev>
In-Reply-To: <163716.rc825231931@nixpkgs.nixlore.dev>
References: <163716@nixpkgs.nixlore.dev> <163716.rc825231931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163716#discussion_r825293933
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -23,7 +23,7 @@ in
>  
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.tomcat85;
> +        default = pkgs.tomcat9;
>          defaultText = literalExpression "pkgs.tomcat85";

Ah yes, good catch. I just did a grep on anything referring to `tomcat8` and found another bad example. I've just corrected it and amended the commit.
