From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Thu, 29 Sep 2022 22:11:27 +0000
Message-ID: <191718.rc984060624@nixpkgs.nixlore.dev>
In-Reply-To: <191718.rc982385008@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.rc982385008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r984060624
X-GitHub-Login: IvarWithoutBones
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

> What's the reason it's called type1 and type2? Does it originate in appimage and its users will know what it means?

They're different versions of the appimage specification, see https://github.com/AppImage/AppImageSpec/blob/master/draft.md#type-1-image-format. This isn't very common knowledge at all, version one hasn't been used for quite a while now. Nothing that I know of uses it.

I proposed an renaming/aliasing `wrapType2` to something along the lines of `mkAppimageDerivation` in a earlier comment on this PR, to make this more intuative.
