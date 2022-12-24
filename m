From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Sat, 24 Dec 2022 05:09:00 +0000
Message-ID: <207453.rc1056739702@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1056739702
X-GitHub-Login: RaitoBezarius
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

I'm not sure to see why this is necessary, is it due to the PERL5LIB thing?
