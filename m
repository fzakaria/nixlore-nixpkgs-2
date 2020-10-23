From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ftputil: fix tests on darwin
Date: Fri, 23 Oct 2020 10:52:36 +0000
Message-ID: <101263.rc510801309@nixpkgs.nixlore.dev>
In-Reply-To: <101263.rc510680047@nixpkgs.nixlore.dev>
References: <101263@nixpkgs.nixlore.dev> <101263.rc510680047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101263#discussion_r510801309
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftputil/default.nix b/pkgs/development/python-modules/ftputil/default.nix
> @@ -18,12 +18,15 @@ buildPythonPackage rec {
> [...]
>        -k "not test_public_servers and not test_real_ftp \
>            and not test_set_parser and not test_repr \
> -          and not test_conditional_upload and not test_conditional_download_with_older_target"
> -  '';
> +          and not test_conditional_upload and not test_conditional_download_with_older_target \
> +  ''
> +  # need until https://ftputil.sschwarzer.net/trac/ticket/140#ticket is fixed
> +  + stdenv.lib.optionalString stdenv.isDarwin ''and not test_error_message_reuse''

Import both stdenv and lib, so you can use the lib shorthand where appropriate. Other than that lgtm.
