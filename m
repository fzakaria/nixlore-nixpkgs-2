From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 09 Feb 2022 23:24:19 +0000
Message-ID: <158534.rc803174126@nixpkgs.nixlore.dev>
In-Reply-To: <158534.rc803140025@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.rc803140025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r803174126
X-GitHub-Login: Gcenx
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

@reckenrode while I’m not familiar with nixpkg if you get stuck with wine reach out.
