From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.16.2 -> 0.16.3
Date: Fri, 19 Nov 2021 16:07:41 +0000
Message-ID: <145754.rc753328621@nixpkgs.nixlore.dev>
In-Reply-To: <145754.rc749498308@nixpkgs.nixlore.dev>
References: <145754@nixpkgs.nixlore.dev> <145754.rc749498308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145754#discussion_r753328621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -28,8 +33,16 @@ appimageTools.wrapType2 rec {
>      p.xorg.libxkbfile
>    ];
>  
> -  # Strip version from binary name.
> -  extraInstallCommands = "mv $out/bin/${name} $out/bin/${pname}";
> +  extraInstallCommands = ''
> +    # Strip version from binary name.

yeah, I know what you mean but striping something from a binary in a build process usually means removing debugging symbols. I just thought the comment is not that optimal.
