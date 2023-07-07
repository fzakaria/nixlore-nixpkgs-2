From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-langservers-extracted: expose vscode-eslint, switch to vscodium
Date: Fri, 07 Jul 2023 22:09:02 +0000
Message-ID: <239650.rc1256542711@nixpkgs.nixlore.dev>
In-Reply-To: <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
References: <239650@nixpkgs.nixlore.dev> <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239650#discussion_r1256542711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -11,20 +10,15 @@ buildNpmPackage rec {
> [...]
> -    # Eliminate the vscode-eslint bin
> -    sed -i '/^\s*"vscode-eslint-language-server":.*bin\//d' package.json package-lock.json
> -  '';
> +  npmDepsHash = "sha256-DhajWr+O0zgJALr7I/Nc5GmkOsa9QXfAQpZCaULV47M=";
>  
>    buildPhase =
>      let
> +      inherit (vscode-extensions.dbaeumer) vscode-eslint;

```suggestion
```
