From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-langservers-extracted: expose vscode-eslint, switch to vscodium
Date: Fri, 07 Jul 2023 22:09:17 +0000
Message-ID: <239650.rc1256543080@nixpkgs.nixlore.dev>
In-Reply-To: <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
References: <239650@nixpkgs.nixlore.dev> <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239650#discussion_r1256543080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -35,11 +29,13 @@ buildNpmPackage rec {
>          --out-dir lib/json-language-server/node/
>        npx babel ${extensions}/markdown-language-features/server/dist/node \
>          --out-dir lib/markdown-language-server/node/
> +      cp -r ${vscode-eslint}/share/vscode/extensions/dbaeumer.vscode-eslint/server/out \

```suggestion
      cp -r ${vscode-extensions.dbaeumer.vscode-eslint}/share/vscode/extensions/dbaeumer.vscode-eslint/server/out \
```
