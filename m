From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: install SVG icon
Date: Sun, 07 Aug 2022 17:37:03 +0000
Message-ID: <185572.rc939699911@nixpkgs.nixlore.dev>
In-Reply-To: <185572.patch.b5da87b45542@nixpkgs.nixlore.dev>
References: <185572@nixpkgs.nixlore.dev> <185572.patch.b5da87b45542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185572#discussion_r939699911
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -42,6 +47,10 @@ in
>  
>      updateScript = ./update-vscode.sh;
>  
> +    postInstall = if stdenv.isDarwin || isInsiders then "" else ''

```suggestion
    postInstall = lib.optionalString (!stdenv.isDarwin && !isInsiders) ''
```
