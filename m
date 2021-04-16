From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Fri, 16 Apr 2021 10:28:05 +0000
Message-ID: <104457.rc614734456@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc613925001@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc613925001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r614734456
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -1,42 +1,39 @@
> -{ buildPerlPackage, lib, fetchurl, fetchpatch, makeWrapper
> -, DBDSQLite, EmailMIME, IOSocketSSL, IPCRun, Plack, PlackMiddlewareReverseProxy
> -, SearchXapian, TimeDate, URI
> -, git, highlight, openssl, xapian
> +{ stdenv, lib, fetchurl, fetchpatch, makeWrapper
> +, perlPackages, git, gnumake, highlight, openssl, xapian

In my experience in Nixpkgs (unfortunately I don't know of anywhere this is documented), it's preferred to take dependencies from a language-specific callPackage when packaging a program in that language.  Pulling them out of the package set tends only to be used when a program not written in that language nevertheless needs a few libraries from that language.  Taking them as explicit inputs has the advantage of making them easily overrideable.
