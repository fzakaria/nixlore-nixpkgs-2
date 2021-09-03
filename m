From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscodium: fix moving files to the trash
Date: Fri, 03 Sep 2021 15:31:14 +0000
Message-ID: <136580.rc701983855@nixpkgs.nixlore.dev>
In-Reply-To: <136580.patch.a75326417df3@nixpkgs.nixlore.dev>
References: <136580@nixpkgs.nixlore.dev> <136580.patch.a75326417df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136580#discussion_r701983855
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -101,6 +101,13 @@ let
>        runHook postInstall
>      '';
>  
> +    preFixup = ''
> +      gappsWrapperArgs+=(
> +        # Add gio to PATH so that moving files to the trash works

```suggestion
        # Add gio to PATH so that moving files to the trash works on systems without desktop environments as well
```
