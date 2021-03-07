From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sun, 07 Mar 2021 09:55:23 +0000
Message-ID: <115270.rc589004219@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc588908653@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc588908653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r589004219
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ qmake qtsvg libsForQt5.poppler libzip ];
> +
> +  phases = [ "unpackPhase" "configurePhase" "buildPhase" "installPhase" "fixupPhase" ];
> +
> +  # We use a separate build-dir as otherwise ld seems to get confused between
> +  # directory and executable name on buildPhase.
> +  configurePhase = ''

This was a bit more difficult change for me, but I think I got it made now. Thanks for suggesting this one (I think some new "clicks" happened in my head now - small but anyway).
