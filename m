From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.geonames: init at 0.3.0
Date: Tue, 11 Jul 2023 21:29:03 +0000
Message-ID: <241259.rc1260302134@nixpkgs.nixlore.dev>
In-Reply-To: <241259.patch.b2f4cdf2fedf@nixpkgs.nixlore.dev>
References: <241259@nixpkgs.nixlore.dev> <241259.patch.b2f4cdf2fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241259#discussion_r1260302134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    description = "Parse and query the geonames database dump";
> +    homepage = "https://gitlab.com/ubports/development/core/geonames";
> +    license = licenses.gpl3Only;
> +    maintainers = teams.lomiri.members;
> +    platforms = platforms.all;
> +    # Cross requires hostPlatform emulation during build
> +    # https://gitlab.com/ubports/development/core/geonames/-/issues/1
> +    broken = stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.emulatorAvailable buildPackages;

canExecute wouldn't work here?
