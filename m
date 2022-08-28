From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: fix tests on M1 Macs
Date: Sun, 28 Aug 2022 11:57:55 +0000
Message-ID: <188596.rc956716478@nixpkgs.nixlore.dev>
In-Reply-To: <188596.rc956711308@nixpkgs.nixlore.dev>
References: <188596@nixpkgs.nixlore.dev> <188596.rc956711308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188596#discussion_r956716478
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -48,6 +48,7 @@ buildPythonPackage rec {
>      ];
>      enterprise_cert = [
>        cryptography
> +    ] ++ lib.optionals (!stdenv.isDarwin || !stdenv.isAarch64) [

Updated :+1:
