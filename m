From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pystray: Add appindicator support
Date: Sat, 19 Nov 2022 10:36:53 +0000
Message-ID: <199761.rc1027071871@nixpkgs.nixlore.dev>
In-Reply-To: <199761.rc1027026229@nixpkgs.nixlore.dev>
References: <199761@nixpkgs.nixlore.dev> <199761.rc1027026229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199761#discussion_r1027071871
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystray/default.nix b/pkgs/development/python-modules/pystray/default.nix
> @@ -12,8 +22,8 @@ buildPythonPackage rec {
>      sha256 = "sha256-8B178MSe4ujlnGBmQhIu+BoAh1doP9V5cL0ermLQTvs=";
>    };
>  
> -  nativeBuildInputs = [ sphinx ];
> -  propagatedBuildInputs = [ pillow xlib six ];
> +  nativeBuildInputs = [ gobject-introspection sphinx ];
> +  propagatedBuildInputs = [ pillow xlib six pygobject3 gtk3 libayatana-appindicator ];

No, I changed the two applications relying on pystray (which is just a package) to dontWrapGapps and added the paths like other python applications does which also relies on the glib ecosystem. I guess the commit/PR name would have been better off saying `pythonPackages.pystray` instead of just pystray in retrospective.
