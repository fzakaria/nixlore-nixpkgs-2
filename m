From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgpod: reduce propagated libraries, cleanup
Date: Sun, 27 Mar 2022 15:54:11 +0000
Message-ID: <165949.rc835927461@nixpkgs.nixlore.dev>
In-Reply-To: <165949.rc835914412@nixpkgs.nixlore.dev>
References: <165949@nixpkgs.nixlore.dev> <165949.rc835914412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165949#discussion_r835927461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -27,20 +40,30 @@ stdenv.mkDerivation rec {
>      "--with-udev-dir=${placeholder "out"}/lib/udev"
>    ] ++ lib.optionals monoSupport [ "--with-mono" ];
>  
> -  dontStrip = true;
> -
> -  propagatedBuildInputs = [ glib libxml2 sqlite zlib sg3_utils

There is no gobject right now. Not sure if this should be added.
