From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: build offline documentation
Date: Sat, 27 May 2023 13:49:40 +0000
Message-ID: <172018.rc1207986777@nixpkgs.nixlore.dev>
In-Reply-To: <172018.patch.19e90c8ff016@nixpkgs.nixlore.dev>
References: <172018@nixpkgs.nixlore.dev> <172018.patch.19e90c8ff016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172018#discussion_r1207986777
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -92,6 +93,14 @@ stdenv.mkDerivation rec {
>      inherit python2 python3;
>    };
>  
> +  # Documentation is maintained separately, without any releases.
> +  sphinxRoot = fetchFromGitHub {

How much does it increase the closure size? Perhaps this behavior can be changed via a `.override` argument ?
