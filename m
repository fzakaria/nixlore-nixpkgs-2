From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: ensure gsetting schema is available
Date: Tue, 02 Aug 2022 06:30:04 +0000
Message-ID: <183969.rc935163116@nixpkgs.nixlore.dev>
In-Reply-To: <183969.rc934939048@nixpkgs.nixlore.dev>
References: <183969@nixpkgs.nixlore.dev> <183969.rc934939048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183969#discussion_r935163116
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
> @@ -35,13 +35,17 @@ stdenv.mkDerivation rec {
> [...]
>    # there is also a build.gradle, but it only seems to be used to vendor 3rd party libraries
>    # and is not able to build the application itself
>    buildPhase = ''
>      (cd build; ant -Dsystem.version=${version} init compile jar)
>    '';
>  
>    installPhase = ''
> +    gappsWrapperArgsHook

ill check that. 
i did already check if it does make a difference, as the `wrapGAppsHook` is already added.
And yes it makes a difference, when `gappsWrapperArgsHook` is called, it additionally adds the needed `GDK_PIXBUF_MODULE_FILE` and `XDG_DATA_DIRS` which are the variables i am looking for. But atm idk why they are missing when just the hook does its job.
