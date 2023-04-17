From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Mon, 17 Apr 2023 19:59:54 +0000
Message-ID: <199379.rc1169213042@nixpkgs.nixlore.dev>
In-Reply-To: <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169213042
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    "-I${pipewire.dev}/include/spa-0.2"
> +    "-Wno-pedantic" # Fails without flag
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];

Do we need `pkg-config`? The build seems to work without it. Also, should `nativeBuildInputs` include `wrapQtAppsHook`?
