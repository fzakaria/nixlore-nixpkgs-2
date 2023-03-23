From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-gradle: init at 3.12.2022110200
Date: Thu, 23 Mar 2023 14:06:08 +0000
Message-ID: <199157.rc1146254616@nixpkgs.nixlore.dev>
In-Reply-To: <199157.rc1131125824@nixpkgs.nixlore.dev>
References: <199157@nixpkgs.nixlore.dev> <199157.rc1131125824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199157#discussion_r1146254616
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2703,6 +2703,18 @@ let
>  
>        ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare-vsliveshare { };
>  
> +      vscjava.vscode-gradle = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscjava";
> +          publisher = "vscode-gradle";
> +          version = "3.12.2022110200";

```
vscjava.vscode-gradle = buildVscodeMarketplaceExtension rec {
        mktplcRef = {
          publisher = "vscjava";
          name = "vscode-gradle";
          version = "3.12.6";
        };
        vsix = fetchurl {
          name = "vscjava.vscode-gradle.zip";
          url = "https://github.com/microsoft/vscode-gradle/releases/download/${mktplcRef.version}/${mktplcRef.publisher}.${mktplcRef.name}-${mktplcRef.version}.vsix";
          hash = "sha256-j4JyhNGsRlJmS8Wj38gLpC1gXVvdPx10cgzP8dXmmNo=";
        };
};
```

@rhoriguchi See if this works for you. [I have not tested.]
@ShamrockLee Any improvement on format?
