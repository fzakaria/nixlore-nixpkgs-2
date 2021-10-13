From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 13:41:11 +0000
Message-ID: <135966.rc728075894@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc726457361@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc726457361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r728075894
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -1,4 +1,9 @@
> -{ lib, stdenv, fetchurl, nixosTests }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, nixosTests
> +, withDefaultPluginsAndThemes ? true

@ajs124 
> wp4nix is now licensed under the EUPL-1.2, but given that all code is either by me or @SlothOfAnarchy, we can also re-license it if anyone would prefer to have it under any other license.
> https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-707875653

also @SlothOfAnarchy

Unfortunately the https://joinup.ec.europa.eu/sites/default/files/custom-page/attachment/2020-03/EUPL-1.2%20EN.txt is not compatible with the MIT license. Would it be fine for you / could you relicense to something MIT compatible? Then I could try to use parts of it if that would be fine for you (mostly https://git.helsinki.tools/helsinki-systems/wp4nix/-/blob/master/default.nix) because I think packaging using SVN makes more sense compared to using the normal download endpoints because of the possibility to update the version without bumping it that you mentioned in the other PR. I would just add the parts of then json files then that are needed. If you would be fine with that would you think that's a good idea forward?
