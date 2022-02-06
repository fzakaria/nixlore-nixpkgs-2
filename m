From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Sun, 06 Feb 2022 23:58:01 +0000
Message-ID: <154158.rc800252039@nixpkgs.nixlore.dev>
In-Reply-To: <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev> <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#discussion_r800252039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  patches = [
> +    ./0001-Make-project-work-on-nix.patch
> +    ./0002-src.pro-added-PREFIX-config-var.patch
> +  ];
> +  nativeBuildInputs = [ qmake pkg-config ];
> +  buildInputs = [ glibmm libarchive pipewire ];
> +
> +  propagatedBuildInput = [

Why do we need to propagate these? Can't we patch exec paths or similar?
