From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Mon, 20 Dec 2021 14:58:21 +0000
Message-ID: <147411.rc772432986@nixpkgs.nixlore.dev>
In-Reply-To: <147411.patch.2dbf96e7cc59@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev> <147411.patch.2dbf96e7cc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#discussion_r772432986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/fix-tokenizer-php81.patch b/pkgs/development/interpreters/php/fix-tokenizer-php81.patch
> @@ -0,0 +1,11 @@
> +diff --git a/ext/tokenizer/Makefile.frag b/ext/tokenizer/Makefile.frag
> +index 745cbfce91..7970027607 100644
> +--- a/ext/tokenizer/Makefile.frag
> ++++ b/ext/tokenizer/Makefile.frag
> +@@ -1,5 +1,4 @@
> +-$(top_srcdir)/ext/tokenizer/tokenizer_data.c: $(top_srcdir)/Zend/zend_language_parser.y
> ++$(top_srcdir)/ext/tokenizer/tokenizer_data.c:

Here not updating the variable essentially removes the rule, which can lead to the data being out of date.
