From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 00:05:19 +0000
Message-ID: <144949.rc744182400@nixpkgs.nixlore.dev>
In-Reply-To: <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744182400
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/adobe-reader/default.nix b/pkgs/applications/misc/adobe-reader/default.nix
> @@ -1,17 +1,29 @@
> [...]
>  
> -let version = "9.5.5"; in
> -
> -stdenv.mkDerivation {
> -  name = "adobe-reader-${version}-1";
> +stdenv.mkDerivation rec {
> +  pname = "adobe-reader";
> +  baseVersion = "9.5.5";

should this be in a `let in` instead?
