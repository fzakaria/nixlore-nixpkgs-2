From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Mon, 26 Dec 2022 18:09:57 +0000
Message-ID: <207453.rc1057313047@nixpkgs.nixlore.dev>
In-Reply-To: <207453.rc1056739702@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.rc1056739702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057313047
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/linuxdoc-tools/default.nix b/pkgs/tools/text/sgml/linuxdoc-tools/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ("--enable-docs=txt info lyx html rtf" + lib.optionalString withLatex " pdf")
> +  ];
> +
> +  LEX="flex";
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/linuxdoc \
> +      --prefix PATH : "${lib.makeBinPath buildInputs}:$out/bin" \

I don't like the look of this either. It seems to both require certain binaries in it's path as well as some of the perl libraries which it ships. The perl libraries seem to be installed in /share/linuxdoc-tools for some reason, which doesn't seem right to me.
