From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Wed, 28 Sep 2022 13:09:05 +0000
Message-ID: <191718.rc982385008@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r982385008
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.section.md b/doc/builders/images/appimagetools.section.md
> @@ -28,21 +28,29 @@ Note how the type 1 AppImage is described as an `ISO 9660 CD-ROM filesystem`, an
>  
>  ## Wrapping {#ssec-pkgs-appimageTools-wrapping}
>  
> -Depending on the type of AppImage you're wrapping, you'll have to use `wrapType1` or `wrapType2`.
> +To create a derivation for a appimage you can use the `wrapType2` builder, which is a wrapper around `buildFHSUserEnv` that extracts the appimage for you and generates a FHS environment to run it in. Any attribute `buildFHSUserEnv` accepts will also be valid in `wrapType2` derivations.

What's the reason it's called type1 and type2? Does it originate in appimage and its users will know what it means? Especially if type1 gets deprecated and that name was made up in Nixpkgs, it may be entirely meaningless to everyone.
