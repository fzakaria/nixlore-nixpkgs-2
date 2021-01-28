From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Thu, 28 Jan 2021 21:02:28 +0000
Message-ID: <108272.rc566404538@nixpkgs.nixlore.dev>
In-Reply-To: <108272.rc566401123@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.rc566401123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r566404538
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -55,13 +55,17 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
>      docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
>    ];
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  propagatedBuildInputs = with python3Packages; ([
>      pyyaml backendPackage jinja2 pygments
>      pypeg2 cssutils pyopengl attrs setuptools

PyOpenGL isn't needed either - that dependency got [removed in v1.0.0](https://github.com/qutebrowser/qutebrowser/blob/master/doc/changelog.asciidoc#v100-2017-10-12) back in 2017 :wink:
