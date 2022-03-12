From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/tomcat:_configure_default_group_and_fix_b?= =?utf-8?q?roken_default_package_=E2=80=A6?=
Date: Sat, 12 Mar 2022 16:41:32 +0000
Message-ID: <163716.rc825323245@nixpkgs.nixlore.dev>
In-Reply-To: <163716.patch.d12186a6017e@nixpkgs.nixlore.dev>
References: <163716@nixpkgs.nixlore.dev> <163716.patch.d12186a6017e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163716#discussion_r825323245
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -127,7 +127,7 @@ in
>        webapps = mkOption {
>          type = types.listOf types.path;
>          default = [ tomcat.webapps ];
> -        defaultText = literalExpression "[ pkgs.tomcat85.webapps ]";
> +        defaultText = literalExpression "[ pkgs.tomcat9.webapps ]";

```suggestion
        defaultText = literalExpression "[ config.services.tomcat.package.webapps ]";
```
is probably better here than the text that was there originally. the old text gave the impression that changing `package` did not also change where this option pulls its value.
