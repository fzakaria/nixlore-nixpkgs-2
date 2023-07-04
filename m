From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-langservers-extracted: expose vscode-eslint, switch to vscodium
Date: Tue, 04 Jul 2023 10:06:45 +0000
Message-ID: <239650.rc1251814170@nixpkgs.nixlore.dev>
In-Reply-To: <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
References: <239650@nixpkgs.nixlore.dev> <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239650#discussion_r1251814170
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -11,20 +10,15 @@ buildNpmPackage rec {
> [...]
>    buildPhase =
>      let
> +      inherit (vscode-extensions.dbaeumer) vscode-eslint;
>        extensions =
>          if stdenv.isDarwin
> -        then "${vscode}/Applications/Visual\\ Studio\\ Code.app/Contents/Resources/app/extensions"
> -        else "${vscode}/lib/vscode/resources/app/extensions";
> +        then "${vscodium}/Applications/Visual\\ Studio\\ Code.app/Contents/Resources/app/extensions"

```suggestion
        then "${vscodium}/Applications/VSCodium.app/Contents/Resources/app/extensions"
```
