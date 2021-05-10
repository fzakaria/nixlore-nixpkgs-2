From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: enable tests and install documentation
Date: Mon, 10 May 2021 17:44:41 +0000
Message-ID: <122370.rc629552554@nixpkgs.nixlore.dev>
In-Reply-To: <122370.rc629522766@nixpkgs.nixlore.dev>
References: <122370@nixpkgs.nixlore.dev> <122370.rc629522766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122370#discussion_r629552554
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -11,10 +20,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> +        --replace http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl \
> +                  ${docbook_xsl}/xml/xsl/docbook/html/docbook.xsl
> +    done
> +  '';
> +
> +  buildPhase = "make $makeFlags all doc";
> +  checkPhase = "make $makeFlags test";
> +  installPhase = "make $makeFlags install install-doc";

Yeah, I just have to set `format = "other";` to override the default `buildPythonApplication` behaviour.
