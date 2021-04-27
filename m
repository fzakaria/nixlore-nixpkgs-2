From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 05:20:55 +0000
Message-ID: <120763.rc620873409@nixpkgs.nixlore.dev>
In-Reply-To: <120763.r645445375@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.r645445375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r620873409
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "roswell";
> +  version = "21.01.14.108";
> +  src = fetchgit {
> +    url = "https://github.com/roswell/roswell.git";
> +    rev = "v${version}";
> +    sha256 = "1hj9q3ig7naky3pb3jkl9yjc9xkg0k7js3glxicv0aqffx9hkp3p";
> +  };

```suggestion
{ lib, stdenv, fetchFromGitHub, automake, gnumake, gnum4,
autoconf, curl, autoreconfHook, makeWrapper, sbcl}:

stdenv.mkDerivation rec {
  pname = "roswell";
  version = "21.01.14.108";
  src = fetchFromGitHub {
    owner = "roswell";
    repo = pname;
    rev = "v${version}";
    sha256 = "1hj9q3ig7naky3pb3jkl9yjc9xkg0k7js3glxicv0aqffx9hkp3p";
  };
```
