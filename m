From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-tools: init at 0.12.1
Date: Tue, 10 Jan 2023 21:26:28 +0000
Message-ID: <208433.rc1066363033@nixpkgs.nixlore.dev>
In-Reply-To: <208433.rc1059556785@nixpkgs.nixlore.dev>
References: <208433@nixpkgs.nixlore.dev> <208433.rc1059556785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208433#discussion_r1066363033
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/alice-tools/default.nix b/pkgs/tools/games/alice-tools/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ];
> +
> +  postPatch = lib.optionalString (withGUI && lib.versionAtLeast qtbase.version "6.0") ''
> +    substituteInPlace src/meson.build \
> +      --replace qt5 qt6
> +
> +    # Don't know if this is a bug in Qt6 or meson but moc, uic & rrc don't get found without this
> +    export PATH=${qtbase.dev}/libexec:$PATH

I'm 99% sure this line https://github.com/NixOS/nixpkgs/pull/186689/files#diff-f02cbc6cb0c526605d88b8e193c234c0fba41464f0d581f5c7c3fb6c96eaf2a1R248 was supposed to have another below it for `-e "/^libexecdir=/ c libexecdir=$dev/libexec"` (since a few lines above it is `moveToOutput libexec "$dev"`). I'll submit another PR to fix sometime in the next few days
