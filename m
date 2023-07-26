From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.1.2 -> 2.2.2
Date: Wed, 26 Jul 2023 09:51:53 +0000
Message-ID: <245442.rc1274694593@nixpkgs.nixlore.dev>
In-Reply-To: <245442.patch.8d6e88d6656f@nixpkgs.nixlore.dev>
References: <245442@nixpkgs.nixlore.dev> <245442.patch.8d6e88d6656f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245442#discussion_r1274694593
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -7,38 +7,49 @@
> [...]
> +  dotnetInstallFlags = [ "--framework" "net7.0" ];
>    executables = [ "git-credential-manager" ];
>  
>    runtimeDeps = [ fontconfig ]
>      ++ lib.optionals withGuiSupport [ libX11 libICE libSM ]
>      ++ lib.optional withLibsecretSupport libsecret;
> -  makeWrapperArgs = lib.optionals withGpgSupport [ "--prefix" "PATH" ":" (lib.makeBinPath [ gnupg pass ]) ];
> +  makeWrapperArgs = lib.optionals withGpgSupport [ "--prefix" "PATH" ":" (lib.makeBinPath [ git gnupg pass ]) ];

`git` should probably be added to the path unconditionally, not just when gpg support is enabled.
