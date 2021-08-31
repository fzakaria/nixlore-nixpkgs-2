From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalonetray: 0.8.3 -> 0.8.4
Date: Tue, 31 Aug 2021 05:49:22 +0000
Message-ID: <136188.rc699001835@nixpkgs.nixlore.dev>
In-Reply-To: <136188.rc698767464@nixpkgs.nixlore.dev>
References: <136188@nixpkgs.nixlore.dev> <136188.rc698767464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136188#discussion_r699001835
X-GitHub-Login: dschrempf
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

Thank you, the first line is indeed enough if the docbook is provided separately.
