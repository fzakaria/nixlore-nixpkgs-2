From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Wed, 30 Aug 2023 04:02:02 +0000
Message-ID: <252244.rc1309609271@nixpkgs.nixlore.dev>
In-Reply-To: <252244.rc1309602331@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.rc1309602331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1309609271
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -337,6 +340,9 @@ mkDerivation (finalAttrs: (lib.optionalAttrs withNativeCompilation {
>    ++ lib.optional withXwidgets "--with-xwidgets"
>    ;
>  
> +  CFLAGS = lib.optional (variant == "macport")
> +    "-include ${./macport_noescape_noop.h}";

Ah, I read the huge thread. Nonetheless,  it deserves at least an accompanying comment, like 

`fixes behavior when compiled in recent LLVM releases`
