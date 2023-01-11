From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-tools: init at 0.12.1
Date: Wed, 11 Jan 2023 01:39:51 +0000
Message-ID: <208433.rc1066498358@nixpkgs.nixlore.dev>
In-Reply-To: <208433.rc1059556785@nixpkgs.nixlore.dev>
References: <208433@nixpkgs.nixlore.dev> <208433.rc1059556785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208433#discussion_r1066498358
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

(Building this PR with the hack removed but on top of that other PR does in fact build -- so yeah this seems to be the fix)
