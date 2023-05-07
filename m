From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Sun, 07 May 2023 23:12:27 +0000
Message-ID: <230375.rc1186929255@nixpkgs.nixlore.dev>
In-Reply-To: <230375.rc1186884107@nixpkgs.nixlore.dev>
References: <230375@nixpkgs.nixlore.dev> <230375.rc1186884107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375#discussion_r1186929255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -76,6 +76,12 @@ let
>      # XDG_DATA_DIRS is used by pressure-vessel (steam proton) and vulkan loaders to find the corresponding icd
>      export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/run/opengl-driver/share:/run/opengl-driver-32/share
> 
> +    # Following XDG spec [1], XDG_DATA_DIRS should default to "/usr/local/share:/usr/share".
> +    # In nix, it is commonly set without containing these values, so we add them as fallback.
> +    #
> +    # [1] <https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html>
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/usr/local/share:/usr/share

I think we would need to duplicate code here. Also probably something for another PR.
