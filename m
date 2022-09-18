From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sun, 18 Sep 2022 21:09:58 +0000
Message-ID: <191718.rc973775582@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r973775582
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.section.md b/doc/builders/images/appimagetools.section.md
> @@ -28,21 +28,29 @@ Note how the type 1 AppImage is described as an `ISO 9660 CD-ROM filesystem`, an
> [...]
> +  extraInstall = appimageContents: ''
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
>  }
>  ```
>  
> -- `name` specifies the name of the resulting image.
> +- `name` specifies the name of the resulting image. Note that `pname` and `version` can be specified instead as well.

I think it would help readability a lot to have the key statement in a brief sentence, and additional information in a subsequent paragraph. The manual is already very densely written, and it would probably help skimming it if it had more visual structure.

Adding it just here would of course make it inconsistent with the existing stuff. But maybe it would be good to start somewhere at all.

```suggestion
- `name` specifies the name of the resulting image.

   Note that `pname` and `version` can be specified instead as well.

```
