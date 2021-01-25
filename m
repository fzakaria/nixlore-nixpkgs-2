From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Mon, 25 Jan 2021 16:19:28 +0000
Message-ID: <106550.rc563852341@nixpkgs.nixlore.dev>
In-Reply-To: <106550.patch.a2807e67f06f@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev> <106550.patch.a2807e67f06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#discussion_r563852341
X-GitHub-Login: SuperSandro2000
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

Did you think about leaving it here unescaped and putting the escapes into the sed? Might be a little bit easier to read.
