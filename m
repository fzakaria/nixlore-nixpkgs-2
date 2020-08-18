From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-remote-hg: fix; refactor
Date: Tue, 18 Aug 2020 15:43:43 +0000
Message-ID: <93298.rc472295755@nixpkgs.nixlore.dev>
In-Reply-To: <93298.rc470952816@nixpkgs.nixlore.dev>
References: <93298@nixpkgs.nixlore.dev> <93298.rc470952816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93298#discussion_r472295755
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,36 +1,33 @@
> [...]
> +  nativeBuildInputs = [
>      asciidoc xmlto docbook_xsl docbook_xml_dtd_45 libxslt libxml2
>    ];
>  
> -  doCheck = false;
> -
> -  installFlags = [ "HOME=\${out}" "install-doc" ];
> +  pythonPath = with python3Packages; [ mercurial ];

How come it needs to be propagated? This isn’t a library, so it should only be used through the executable wrapper, which includes Mercurial anyway, right?
