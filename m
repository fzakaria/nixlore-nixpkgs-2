From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: Add update script
Date: Tue, 17 Nov 2020 19:20:24 +0000
Message-ID: <104072.rc525424999@nixpkgs.nixlore.dev>
In-Reply-To: <104072.patch.de6eb0eb00d8@nixpkgs.nixlore.dev>
References: <104072@nixpkgs.nixlore.dev> <104072.patch.de6eb0eb00d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104072#discussion_r525424999
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -38,10 +31,51 @@ rustPlatform.buildRustPackage rec {
>        --prefix PATH : "${stdenv.lib.makeBinPath [ less ]}"
>    '';
>  
> +  passthru = {
> +    tests = { inherit (nixosTests) bat; };
> +
> +    updateScript = writeScript "update.sh" ''
> +      #!${stdenv.shell}

If you use `writeShellScript` instead you can avoid the shebang line and Nix will syntax-check it for you.

```suggestion
    updateScript = writeShellScript "update.sh" ''
```
