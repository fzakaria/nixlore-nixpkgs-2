From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Mon, 13 Feb 2023 09:45:40 +0000
Message-ID: <210593.rc1104215095@nixpkgs.nixlore.dev>
In-Reply-To: <210593.rc1070327684@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev> <210593.rc1070327684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#discussion_r1104215095
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +106,10 @@ let
>  
>      preFixup = ''
>        gappsWrapperArgs+=(
> +        --set GTK_USE_PORTAL 1
> +        ${ # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde

```suggestion
        # we cannot use runtimeDependencies, otherwise libdbusmenu does not work on kde,
        # see https://github.com/NixOS/nixpkgs/issues/65680
        ${
```
