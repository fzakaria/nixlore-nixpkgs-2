From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-remote-hg: fix; refactor
Date: Tue, 18 Aug 2020 18:13:26 +0000
Message-ID: <93298.rc472389405@nixpkgs.nixlore.dev>
In-Reply-To: <93298.rc470952816@nixpkgs.nixlore.dev>
References: <93298@nixpkgs.nixlore.dev> <93298.rc470952816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93298#discussion_r472389405
X-GitHub-Login: jonringer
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

it's how python packaging works on nixpkgs https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function, the transitive python package set is constructed off of propagated python packages.

`buildPythonApplication` will "end" this propagation to other packages which use `git-remote-hg`
