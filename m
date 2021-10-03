From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior: 2.5.3 -> 2.6.0
Date: Sun, 03 Oct 2021 13:52:38 +0000
Message-ID: <140360.rc720832498@nixpkgs.nixlore.dev>
In-Reply-To: <140360.rc720823545@nixpkgs.nixlore.dev>
References: <140360@nixpkgs.nixlore.dev> <140360.rc720823545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140360#discussion_r720832498
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
> @@ -1,34 +1,27 @@
> [...]
> +    fetchSubmodules = true;
> +  };
>  
> -  postUnpack = ''
> -    mv test ${sourceRoot}
> +  postPatch = ''
> +    sed 's#xdg-open#${lib.getBin xdg-utils}/xdg-open#' \
> +      --in-place src/commands/CmdNews.cpp

Also it should be `${lib.getBin xdg-utils}/bin/xdg-open`. Now fixed.
