From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passky-desktop: 7.1.0 -> 8.1.1
Date: Thu, 05 Oct 2023 09:55:46 +0000
Message-ID: <207730.rc1347143656@nixpkgs.nixlore.dev>
In-Reply-To: <207730.patch.ede650b45777@nixpkgs.nixlore.dev>
References: <207730@nixpkgs.nixlore.dev> <207730.patch.ede650b45777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207730#discussion_r1347143656
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passky-desktop/default.nix b/pkgs/applications/misc/passky-desktop/default.nix
> @@ -1,59 +1,66 @@
> [...]
> +    type = "Application";
> +    desktopName = "passky";
> +    comment = "Simple, modern, open source and secure password manager.";
> +    icon = "passky";
> +    exec = "passky %U";
> +    categories = [ "Utility" ];
> +    startupWMClass = "Passky";
> +  };

```suggestion
  desktopItems = [(makeDesktopItem {
    name = "Passky";
    type = "Application";
    desktopName = "passky";
    comment = "Simple, modern, open source and secure password manager.";
    icon = "passky";
    exec = "passky %U";
    categories = [ "Utility" ];
    startupWMClass = "Passky";
  })];
```
