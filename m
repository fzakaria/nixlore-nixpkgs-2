From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Tue, 06 Oct 2020 07:52:24 +0000
Message-ID: <99422.rc500074489@nixpkgs.nixlore.dev>
In-Reply-To: <99422.rc499148587@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev> <99422.rc499148587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#discussion_r500074489
X-GitHub-Login: doronbehar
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

@AndersonTorres in the case of an autoconf build, moving to `fetchFromGitHub` means that `autoreconfHook` is needed as well, and specifically this project will require patching https://github.com/rgxg/rgxg/blob/master/version.sh . To get rid this hassle, I'd advise switching back to `fetchurl`.
