From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 22 Feb 2021 16:26:49 +0000
Message-ID: <95831.rc580390081@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc496289091@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc496289091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r580390081
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,146 @@
> [...]
> +    mimeType = "text/x-r-source;text/x-r;text/x-R;text/x-r-doc;text/x-r-sweave;text/x-r-markdown;text/x-r-html;text/x-r-presentation;application/x-r-data;application/x-r-project;text/x-r-history;text/x-r-profile;text/x-tex;text/x-markdown;text/html;text/css;text/javascript;text/x-chdr;text/x-csrc;text/x-c++hdr;text/x-c++src;";
> +  };
> +
> +  qtWrapperArgs = [ ''--suffix PATH : ${gnumake}/bin'' ];
> +
> +  postInstall = ''
> +      mkdir $out/share
> +      cp -r ${desktopItem}/share/applications $out/share

I'm a nixpkgs novice, this was also take from the default.nix for rstudio, but it seems like a symlink would be sufficient here.
