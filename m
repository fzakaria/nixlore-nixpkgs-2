From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20190909 -> 20210625, import sage update patch
Date: Fri, 21 May 2021 14:20:57 +0000
Message-ID: <123692.rc636958834@nixpkgs.nixlore.dev>
In-Reply-To: <123692.rc636450953@nixpkgs.nixlore.dev>
References: <123692@nixpkgs.nixlore.dev> <123692.rc636450953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123692#discussion_r636958834
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eclib/default.nix b/pkgs/development/libraries/eclib/default.nix
> @@ -14,16 +14,14 @@ assert withFlint -> flint != null;
> [...]
> -  src = fetchFromGitHub {
> -    owner = "JohnCremona";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0y1vdi4120gdw56gg2dn3wh625yr9wpyk3wpbsd25w4lv83qq5da";
> +  src = fetchurl {
> +    url = "https://github.com/JohnCremona/eclib/releases/download/${version}/eclib-${version}.tar.bz2";
> +    sha256 = "sha256-cCm44EsrQ0mUA+E50XVt6E7Oz5lXhyZTI82w2QHaBqs=";

> I think I'll ping again you once this reaches a Sage beta.

:+1: 

> The main reason for the change is that v20210503 is not tagged. Combined with the fact that eclib release tarballs are now manually uploaded by the developer (no longer just a repository snapshot automatically created by GitHub), it looked like the most authoritative source.

I see, thank you for clarifying. It would be nice to add this information to the package declaration. I like to put information like "releases not tagged, update hash on `src` on update" near the `version` attribute where it is easy to spot when someone tries to update (and visible in the diff when reviewing and update).

A comment about the manually uploaded release tarballs would also be nice to have.
