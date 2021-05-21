From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20190909 -> 20210625, import sage update patch
Date: Fri, 21 May 2021 15:48:47 +0000
Message-ID: <123692.rc637023541@nixpkgs.nixlore.dev>
In-Reply-To: <123692.rc636450953@nixpkgs.nixlore.dev>
References: <123692@nixpkgs.nixlore.dev> <123692.rc636450953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123692#discussion_r637023541
X-GitHub-Login: SuperSandro2000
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

Why can't we ping upstream that they start to tag the releases again? This just makes downstream life harder.
