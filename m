From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Tue, 18 Apr 2023 04:49:34 +0000
Message-ID: <199379.rc1169484697@nixpkgs.nixlore.dev>
In-Reply-To: <199379.rc1169213042@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.rc1169213042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169484697
X-GitHub-Login: michaelBelsanti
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

Also it seems to me the wrapQtAppsHook is being run since it is called by libsForQt5.callPackage. The output is correctly wrapped.
