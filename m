From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.colord: fix build
Date: Thu, 30 Jun 2022 11:46:00 +0000
Message-ID: <179682.rc910925805@nixpkgs.nixlore.dev>
In-Reply-To: <179682.rc910909408@nixpkgs.nixlore.dev>
References: <179682@nixpkgs.nixlore.dev> <179682.rc910909408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179682#discussion_r910925805
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -18,14 +18,15 @@
> [...]
>  , shared-mime-info
>  , sane-backends
>  , docbook_xsl
>  , docbook_xsl_ns
>  , docbook_xml_dtd_412
>  , gtk-doc
>  , libxslt
> +, enableDaemon ? !stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isStatic

It works on static — in fact the problem is that rustc assumes that "musl" always means static, and that's why it doesn't work with dynamic musl.
