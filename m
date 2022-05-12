From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Thu, 12 May 2022 17:48:28 +0000
Message-ID: <172451.rc871658414@nixpkgs.nixlore.dev>
In-Reply-To: <172451.patch.451135d15e7e@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev> <172451.patch.451135d15e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#discussion_r871658414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -278,19 +383,18 @@ in (mkDrv rec {
> [...]
> +      wrapQtApp $prog
> +    done
>    '';
>  
>    dontWrapQtApps = true;
>  
>    configureFlags = [
>      (if withHelp then "" else "--without-help")

```suggestion
  configureFlags = lib.optional (!withHelp) "--without-help";
    ++ [
```
