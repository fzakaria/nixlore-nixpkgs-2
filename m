From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 23.6.6 -> 23.7.1
Date: Thu, 13 Jul 2023 01:46:25 +0000
Message-ID: <243123.rc1261884374@nixpkgs.nixlore.dev>
In-Reply-To: <243123.rc1261715619@nixpkgs.nixlore.dev>
References: <243123@nixpkgs.nixlore.dev> <243123.rc1261715619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243123#discussion_r1261884374
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -19,14 +19,14 @@
> [...]
>    inherit pname appname version;
>  
>    src = fetchurl {
> -    url = "https://download.tuxfamily.org/${pname}/src/${pname}-${version}.tar.xz";
> -    hash = "sha256-UXEnoe8TovzghKtEXDis5Gk93oDEyJhhNXMnGaK5VXI=";
> +    url = "https://github.com/pbek/QOwnNotes/releases/download/v${version}/qownnotes-${version}.tar.xz";
> +    hash = "sha256-xrt9xeBANcrTf84YR8jLDZkoTAQ4SXrlGsVJPXCefqw=";
>    };

Many upstreams will not actively maintain GitHub Releases, we must use fetchFromGitHub to get the source code corresponding to a tag/rev
If the upstream officially maintains GitHub Releases, there is no need to use fetchFromGitHub instead. The code provided by Releases may delete unnecessary files such as github ci, which is cleaner
https://github.com/pbek/QOwnNotes/issues/2799
