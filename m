From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 21:55:44 +0000
Message-ID: <116365.rc623428696@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623384297@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623384297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623428696
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eclib/default.nix b/pkgs/development/libraries/eclib/default.nix
> @@ -14,7 +14,7 @@ assert withFlint -> flint != null;
>  
>  stdenv.mkDerivation rec {
>    pname = "eclib";
> -  version = "20210223"; # upgrade might break the sage interface
> +  version = "20190909"; # upgrade might break the sage interface

Way ahead of you, see https://github.com/JohnCremona/eclib/issues/64 :)

When updating Sage 9.2 to eclib 20210226, I discovered that 20210223 was not an "actual" release (see above). Upstream just bumps versions sometimes, but that does not mean it is a new release unless it appears at https://github.com/JohnCremona/eclib/releases as a release and not just a tag. Although 20210223 is not a release, there are newer releases of eclib, so perhaps I should have updated to 20210415 (say). However, the required Sage patches (tracked at https://trac.sagemath.org/ticket/31443) introduce API changes, so I am basically waiting for them to land before updating eclib. This will happen after 9.3.
