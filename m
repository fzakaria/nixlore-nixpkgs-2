From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Tue, 06 Oct 2020 11:41:08 +0000
Message-ID: <99422.rc500207397@nixpkgs.nixlore.dev>
In-Reply-To: <99422.rc499148587@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev> <99422.rc499148587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#discussion_r500207397
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rgxg";
> +  version = "0.1.2";
> +
> +  src = fetchurl {

Oh, I see this now.
Can't we just ignore it? If `version.sh` just spits a fixed string, we can emulate it directly on the shell.

It is ugly, but works as expected.

Also, the only place version.sh is being called is https://github.com/rgxg/rgxg/blob/master/autogen.sh
