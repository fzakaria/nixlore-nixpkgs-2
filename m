From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 09 May 2023 12:44:32 +0000
Message-ID: <205954.rc1188540147@nixpkgs.nixlore.dev>
In-Reply-To: <205954.rc1188517197@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.rc1188517197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1188540147
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -38,8 +30,85 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  runScript = writeShellScript "insync-wrapper.sh" ''
> +    export QT_STYLE_OVERRIDE=Fusion
> +    exec "${insync-pkg.outPath}/lib/insync/insync" "$@"
> +  '';
> +  # "insync start" command starts a daemon.
> +  dieWithParent = false;

> Do we really must enforce the qt style?

Not necessarily, it was added to suppress one warning from Qt output.

>  Do we need to use multiPkgs aka 32 and 64 bit?

No, only 64bit binaries are shipped from the vendor.
