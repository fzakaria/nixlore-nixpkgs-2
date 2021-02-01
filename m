From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.smbclient: init at 1.0.4
Date: Mon, 01 Feb 2021 02:30:29 +0000
Message-ID: <111515.rc567532263@nixpkgs.nixlore.dev>
In-Reply-To: <111515.patch.dd147bbc64cd@nixpkgs.nixlore.dev>
References: <111515@nixpkgs.nixlore.dev> <111515.patch.dd147bbc64cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111515#discussion_r567532263
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/smbclient/default.nix b/pkgs/development/php-packages/smbclient/default.nix
> @@ -0,0 +1,13 @@
> +{ buildPecl, lib, pkgs }:
> +buildPecl {
> +  pname = "smbclient";
> +  version = "1.0.4";
> +  sha256 = "07p72m5kbdyp3r1mfxhiayzdvymhc8afwcxa9s86m96sxbmlbbp8";
> +
> +  LIBSMBCLIENT_INCDIR = "${pkgs.samba.dev}/include/samba-4.0";

After reading [config.m4](https://github.com/eduardok/libsmbclient-php/blob/1.0.4/config.m4) I had the feeling an upstream fix might be required. I don't have the skills for this type of fix, so I just used this hack instead.

@jtojnar would know what to do...
