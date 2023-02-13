From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Mon, 13 Feb 2023 21:25:50 +0000
Message-ID: <215715.rc1105033308@nixpkgs.nixlore.dev>
In-Reply-To: <215715.rc1103446559@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev> <215715.rc1103446559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#discussion_r1105033308
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -45,11 +45,6 @@ in
>      hash = "sha256-KPQLgXSonuOgphagYN2JN+CMIpmjTIPUTCqOPDk0UYU=";
>    };
>  
> -  # Fixes error
> -  # Couldn’t recognize the image file format for file "*.svg"

the issue was that `GDK_PIXBUF_MODULE_FILE` pointed to the gdk-pixbuf module file instead of the one in librsvg but that should be fixed since https://github.com/NixOS/nixpkgs/pull/208537
