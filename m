From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgpod: reduce propagated libraries, cleanup
Date: Sun, 27 Mar 2022 15:54:31 +0000
Message-ID: <165949.rc835927511@nixpkgs.nixlore.dev>
In-Reply-To: <165949.rc835915168@nixpkgs.nixlore.dev>
References: <165949@nixpkgs.nixlore.dev> <165949.rc835915168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165949#discussion_r835927511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgda/default.nix b/pkgs/development/libraries/libgda/default.nix
> @@ -65,6 +61,10 @@ stdenv.mkDerivation rec {
>      postgresql
>    ];
>  
> +  propagatedBuildInputs = [
> +    libxml2

~~gthread is glib? and should we move gobject from native to propagated?~~

Both are glib but we have no glib here. Is that maybe already propagated?
