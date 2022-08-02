From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Tue, 02 Aug 2022 01:20:37 +0000
Message-ID: <184409.rc935032420@nixpkgs.nixlore.dev>
In-Reply-To: <184409.rc934920115@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.rc934920115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r935032420
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    sha256 = "sha256-UEzidH4ZWggcOWHHuAclHbbgATDBdogL99Ze0PlwRoc=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config vala intltool autoreconfHook wrapGAppsHook ];
> +  buildInputs = [ lightdm gtk3 pixman libcanberra libX11 libXext ];
> +
> +  postPatch = ''
> +    mkdir m4

Got it; the build was failing during the autoreconfPhase unless this directory was manually created.
