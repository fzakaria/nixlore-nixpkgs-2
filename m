From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Mon, 25 Jan 2021 17:47:36 +0000
Message-ID: <106550.rc563920474@nixpkgs.nixlore.dev>
In-Reply-To: <106550.rc563852341@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev> <106550.rc563852341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#discussion_r563920474
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -42,9 +43,20 @@ mkDerivation rec {
>      # the unrar patch is not from debian
>    ] ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
>  
> +  escaped_pyqt5_dir = builtins.replaceStrings ["/"] ["\\/"] (toString python3Packages.pyqt5);
> +  platform_tag =
> +    if stdenv.hostPlatform.isDarwin then
> +      ''\"WS_MACX\"''

Changed, indeed looks better.
