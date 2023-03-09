From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Thu, 09 Mar 2023 15:23:08 +0000
Message-ID: <205220.rc1131192078@nixpkgs.nixlore.dev>
In-Reply-To: <205220.rc1084017409@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.rc1084017409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1131192078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/stgit/default.nix b/pkgs/applications/version-management/stgit/default.nix
> @@ -1,32 +1,37 @@
> [...]
> +    sha256 = "sha256-ab85aX1eYuyUYR4x3Bh0pRd5xUrxrrX/9ilnBSFv/SA=";
>    };
> +  cargoHash = "sha256-3RuexRvsekzcACTMqZw1701eNwenKgBFHZ4Apd84Lag=";
>  
> -  nativeBuildInputs = [ installShellFiles asciidoc xmlto docbook_xsl docbook_xml_dtd_45 python3Packages.setuptools ];
> +  nativeBuildInputs = [ pkg-config installShellFiles asciidoc xmlto docbook_xsl docbook_xml_dtd_45 perl ];
> +  buildInputs = [ libgit2 curl bzip2 ];
> +  propagatedBuildInputs = [ git ];

makeWrapper does not need the package to be in any inputs
