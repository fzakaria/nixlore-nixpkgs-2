From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 08:23:36 +0000
Message-ID: <102764.rc518590603@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc517657215@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc517657215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r518590603
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +with stdenv.lib;
> +with python3.pkgs;
> +
> +buildPythonApplication rec {
> +  pname = "pass_secret_service";

pname should follow the attribute name and thus be normalized. The PyPI pname can be different, becaus that needs to correspond to the filename on the PyPI server that is downloaded.
