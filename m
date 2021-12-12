From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 12 Dec 2021 20:22:20 +0000
Message-ID: <95831.rc767322569@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc767218054@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc767218054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r767322569
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -30,6 +31,9 @@
>  , nodejs
>  , mkYarnModules
>  , qmake
> +, server ? false # build server version
> +, sqlite

No, it will be an error if undefined as pattern matching isn't lazy. This is only going to be a problem if something is removed from nixpkgs, at which point we need to fix this expression anyway.
