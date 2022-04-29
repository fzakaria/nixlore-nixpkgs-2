From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnuradio3_8.pkgs.osmosdr: reduce closure size in total by ~300MB
Date: Fri, 29 Apr 2022 10:28:41 +0000
Message-ID: <170811.rc861681867@nixpkgs.nixlore.dev>
In-Reply-To: <170811.rc861573871@nixpkgs.nixlore.dev>
References: <170811@nixpkgs.nixlore.dev> <170811.rc861573871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170811#discussion_r861681867
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qwt/default.nix b/pkgs/development/libraries/qwt/default.nix
> @@ -4,6 +4,8 @@ stdenv.mkDerivation rec {
>    pname = "qwt";
>    version = "6.2.0";
>  
> +  outputs = [ "out" "dev" ];

So if I understand correctly, with this change, referencing `qwt.dev` pulls `boost.dev` which is very large? And that's what this PR is mostly about?
