From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 09 Feb 2022 22:43:18 +0000
Message-ID: <158534.rc803151712@nixpkgs.nixlore.dev>
In-Reply-To: <158534.rc803140025@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.rc803140025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r803151712
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/MoltenVK/default.nix b/pkgs/os-specific/darwin/MoltenVK/default.nix
> @@ -0,0 +1,205 @@
> [...]
> +    # Specify the libraries to link directly since XCFrameworks are not being used.
> +    ./createDylib.patch
> +    # Move `mvkGitRevDerived.h` to a stable location
> +    ./gitRevHeaderStability.patch
> +    # Fix the Xcode projects to play nicely with `xcbuild`.
> +    ./MoltenVKShaderConverter.xcodeproj.patch
> +    ./MoltenVK.xcodeproj.patch
> +  ] ++ lib.optionals supportDxvk [

The problem is Metal does not support geometry shaders, which causes DXVK to issue a hard error when they’re not present even when the application being run doesn’t need them. For example, FF XIV will crash with a fatal DirectX error even though that game obviously works if you lie to DXVK about support for them. Since this is really just a workaround for DXVK and WINE, I’m going to follow @Gcenx’s suggestion to move the patch to WINE and drop it from this derivation.
