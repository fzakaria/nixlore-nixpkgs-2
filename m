From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi{-wayland,-gbm}: use LTS jdk11
Date: Fri, 16 Apr 2021 14:32:41 +0000
Message-ID: <119611.rc614885835@nixpkgs.nixlore.dev>
In-Reply-To: <119611.rc614815358@nixpkgs.nixlore.dev>
References: <119611@nixpkgs.nixlore.dev> <119611.rc614815358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119611#discussion_r614885835
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26838,14 +26838,18 @@ in
> [...]
> +    jre_headless = jdk11_headless;
>      gbmSupport = true;
>    };
>  
> -  kodi-cli = callPackage ../tools/misc/kodi-cli { };
> +  kodi-cli = callPackage ../tools/misc/kodi-cli {
> +    jre_headless = jdk11_headless;
> +  };

I first tested building it, and it failed, but actually it was a dependency that failed to build. Fixed it now.
