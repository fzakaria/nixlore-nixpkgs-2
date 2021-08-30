From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalonetray: 0.8.3 -> 0.8.4
Date: Mon, 30 Aug 2021 19:58:29 +0000
Message-ID: <136188.rc698767464@nixpkgs.nixlore.dev>
In-Reply-To: <136188.patch.c2f8476de0d9@nixpkgs.nixlore.dev>
References: <136188@nixpkgs.nixlore.dev> <136188.patch.c2f8476de0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136188#discussion_r698767464
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/stalonetray/default.nix b/pkgs/applications/window-managers/stalonetray/default.nix
> @@ -1,29 +1,63 @@
> [...]
> +      ac_str = "AC_SUBST(DOCBOOK_ROOT)";
> +      ac_str_sub = "DOCBOOK_ROOT=${db_root}; ${ac_str}";
> +      dtd_str = "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd";
> +      dtd_str_sub = "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd";
> +    in
> +      ''
> +        substituteInPlace configure.ac --replace '${ac_str}' '${ac_str_sub}'
> +        substituteInPlace stalonetray.xml.in --replace '${dtd_str}' '${dtd_str_sub}'

Given that `xsltproc` gets `--nonet`, should the first part suffice?
