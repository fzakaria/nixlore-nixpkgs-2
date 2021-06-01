From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: add desktop item
Date: Tue, 01 Jun 2021 19:17:17 +0000
Message-ID: <124891.rc643415898@nixpkgs.nixlore.dev>
In-Reply-To: <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
References: <124891@nixpkgs.nixlore.dev> <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124891#discussion_r643415898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
> @@ -27,12 +28,35 @@ in
> [...]
> +        terminal = "false";
> +        categories = "Graphics;Science;Engineering";
> +        mimeType = "application/x-extension-sb;application/x-antimony;";
> +        extraEntries = ''
> +          StartupWMClass=antimony
> +          Version=1.0
> +        '';
> +      })

```suggestion
    desktopItems = [
      (makeDesktopItem {
        name = "antimony";
        desktopName = "Antimony";
        comment="Tree-based Modeler";
        genericName = "CAD Application";
        exec = "antimony %f";
        icon = "antimony";
        terminal = "false";
        categories = "Graphics;Science;Engineering";
        mimeType = "application/x-extension-sb;application/x-antimony;";
        extraEntries = ''
          StartupWMClass=antimony
          Version=1.0
        '';
      })
```
