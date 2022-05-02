From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php.extensions: improve correctness and usability
Date: Mon, 02 May 2022 02:37:12 +0000
Message-ID: <170962.rc862563639@nixpkgs.nixlore.dev>
In-Reply-To: <170962.patch.9cdbd72004ed@nixpkgs.nixlore.dev>
References: <170962@nixpkgs.nixlore.dev> <170962.patch.9cdbd72004ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170962#discussion_r862563639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -518,10 +541,23 @@ lib.makeScope pkgs.newScope (self: with self; {
>          { name = "pspell"; configureFlags = [ "--with-pspell=${aspell}" ]; }
>          {
>            name = "readline";
> -          buildInputs = [ libedit readline ];
> -          configureFlags = [ "--with-readline=${readline.dev}" ];
> -          postPhpize = lib.optionalString (lib.versionOlder php.version "7.4") ''

I have a patch that removes all these < 7.4 detrita, will submit it later so that this is not blocked any more.
