From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Sun, 05 Feb 2023 17:30:43 +0000
Message-ID: <205220.rc1096750946@nixpkgs.nixlore.dev>
In-Reply-To: <205220.rc1084017409@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.rc1084017409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1096750946
X-GitHub-Login: skyfmmf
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

You mean, I should keep git in `buildInputs` and run makeWrapper/wrapProgram with `--prefix PATH : ${lib.makeBinPath [ git ]}` in `installPhase` instead?
