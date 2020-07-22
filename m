From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glogg: enable on darwin
Date: Wed, 22 Jul 2020 15:05:55 +0000
Message-ID: <93649.rc458863424@nixpkgs.nixlore.dev>
In-Reply-To: <93649.rc458849225@nixpkgs.nixlore.dev>
References: <93649@nixpkgs.nixlore.dev> <93649.rc458849225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93649#discussion_r458863424
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/glogg/default.nix b/pkgs/tools/text/glogg/default.nix
> @@ -1,29 +1,42 @@
> [...]
>      description = "The fast, smart log explorer";
>      longDescription = ''
>        A multi-platform GUI application to browse and search through long or complex log files. It is designed with programmers and system administrators in mind. glogg can be seen as a graphical, interactive combination of grep and less.
>      '';
>      homepage = "https://glogg.bonnefon.org/";
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> +    platforms = with platforms; linux ++ darwin;

Out of curiosity, what is the benefit of using `platforms.unix`? Surely I can't test it on all kinds of BSD, cygwin, solaris. But I can test it only on linux and darwin.
