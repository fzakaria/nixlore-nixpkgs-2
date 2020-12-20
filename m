From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: build with broadway backend
Date: Sun, 20 Dec 2020 08:01:08 +0000
Message-ID: <107211.rc546338260@nixpkgs.nixlore.dev>
In-Reply-To: <107211.patch.e8f4028f8558@nixpkgs.nixlore.dev>
References: <107211@nixpkgs.nixlore.dev> <107211.patch.e8f4028f8558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107211#discussion_r546338260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -94,6 +94,7 @@ stdenv.mkDerivation rec {
>      "-Dgtk_doc=${boolToString withGtkDoc}"
>      "-Dtests=false"
>      "-Dtracker3=${boolToString trackerSupport}"
> +    "-Dbroadway_backend=true"

It would be nice if there was a conditional for this. In https://github.com/NixOS/nixpkgs/pull/106740 I noticed that for instance tracker support causes problems for an application packaged with autopatchelf and that uses gtk3, so I don't know if broadway_backend will cause issues in the future but you can never know.
