From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnnPackages: Remove statically linked .a files.
Date: Thu, 11 Mar 2021 00:04:40 +0000
Message-ID: <115768.rc591969299@nixpkgs.nixlore.dev>
In-Reply-To: <115768.rc591805431@nixpkgs.nixlore.dev>
References: <115768@nixpkgs.nixlore.dev> <115768.rc591805431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115768#discussion_r591969299
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -8,6 +8,14 @@
>  , cudatoolkit
>  , fetchurl
>  , addOpenGLRunpath
> +, # The distributed version of CUDNN includes both dynamically liked .so files,
> +  # as well as statically linked .a files.  However, CUDNN is quite large
> +  # (multiple gigabytes), so you can save some space in your nix store by
> +  # removing the statically linked libraries if you are not using them.
> +  #

I disagree with this as well.  I think the longer explanation is easier to understand for users.
