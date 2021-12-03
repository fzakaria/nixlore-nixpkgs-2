From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 18:53:50 +0000
Message-ID: <148257.rc762171561@nixpkgs.nixlore.dev>
In-Reply-To: <148257.r822983651@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.r822983651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r762171561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25491,7 +25492,7 @@ with pkgs;
>      svnSupport = true;
>      guiSupport = true;
>      sendEmailSupport = true;
> -    withLibsecret = !stdenv.isDarwin;
> +    libsecret = if !stdenv.isDarwin then libsecret else null;

This can lead to strange errors on linux which tend to be harder to debug.
