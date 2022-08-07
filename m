From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Sun, 07 Aug 2022 12:55:37 +0000
Message-ID: <184409.rc939663660@nixpkgs.nixlore.dev>
In-Reply-To: <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r939663660
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    rev = "1.5.9";
> +    sha256 = "sha256-UEzidH4ZWggcOWHHuAclHbbgATDBdogL99Ze0PlwRoc=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config vala intltool autoreconfHook wrapGAppsHook ];
> +  buildInputs =
> +    [ lightdm gtk3 pixman libcanberra libX11 libXext ]
> +    ++ lib.optionals numlockSupport [ numlockx ];

Not sure, maybe we don't need numlockx in buildInputs at all if it is only called once in `src/slick-greeter.vala` as `Process.spawn_command_line_sync` and the path is fixed with `substituteInPlace`.
