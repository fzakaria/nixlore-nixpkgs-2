From: "dansbandit" <dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Wed, 12 Apr 2023 06:47:04 +0000
Message-ID: <220465.rc1163693624@nixpkgs.nixlore.dev>
In-Reply-To: <220465.rc1163642923@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.rc1163642923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1163693624
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-djvulibre";
> +  version = "unstable-2023-04-11";
> +
> +  src = fetchFromGitHub {
> +    owner = "FriedrichFroebel";

It may be unpopular, but it's needed along with [ocrodjvu](https://github.com/FriedrichFroebel/ocrodjvu) to run [djvu2pdf](https://github.com/rbrito/djvu2pdf/tree/fixes-for-djvu2pdf), which is the only way that I know of to preserve the textlayer when converting a .djvu to a .pdf.
