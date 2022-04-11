From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Mon, 11 Apr 2022 22:05:29 +0000
Message-ID: <166334.rc847772068@nixpkgs.nixlore.dev>
In-Reply-To: <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev> <166334.patch.cae8d1a2ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#discussion_r847772068
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -4,15 +4,15 @@
>  , openssh, pcre2, bash
>  , asciidoc, texinfo, xmlto, docbook2x, docbook_xsl, docbook_xml_dtd_45
>  , libxslt, tcl, tk, makeWrapper, libiconv
> -, svnSupport, subversionClient, perlLibs, smtpPerlLibs
> +, svnSupport ? false, subversionClient, perlLibs, smtpPerlLibs

Btw: If we add the defaults here we should probably also remove them from `git` in `pkgs/top-level/all-packages.nix`:
```
    svnSupport = false;         # for git-svn support
    guiSupport = false;         # requires tcl/tk
    sendEmailSupport = false;   # requires plenty of perl libraries
```

And IMO this should go into a dedicated commit as it's unrelated.
