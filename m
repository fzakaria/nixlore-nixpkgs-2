From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Mon, 07 Mar 2022 13:42:01 +0000
Message-ID: <157087.rc820713552@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r820713552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    icon = "hdrmerge";
> +    exec = "@out@/bin/hdrmerge -F";
> +    categories = [ "Graphics" ];
> +    mimeTypes = [ "image/x-dcraw" "image/x-adobe-dng" ];
> +    terminal = false;
> +  };
> +
> +  desktopItems = [ desktopItem ];

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "HDRMerge";
      genericName = "HDR raw image merge";
      desktopName = "HDRMerge";
      comment = meta.description;
      icon = "hdrmerge";
      exec = "@out@/bin/hdrmerge -F";
      categories = [ "Graphics" ];
      mimeTypes = [ "image/x-dcraw" "image/x-adobe-dng" ];
      terminal = false;
    )
  };
```
