From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mate: fix inactive settings and make session work without display managers
Date: Wed, 06 Apr 2022 16:18:02 +0000
Message-ID: <166756.rc844139701@nixpkgs.nixlore.dev>
In-Reply-To: <166756.rc844138045@nixpkgs.nixlore.dev>
References: <166756@nixpkgs.nixlore.dev> <166756.rc844138045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166756#discussion_r844139701
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
> @@ -42,6 +42,7 @@ let
>      mate-sensors-applet = callPackage ./mate-sensors-applet { };
>      mate-session-manager = callPackage ./mate-session-manager { };
>      mate-settings-daemon = callPackage ./mate-settings-daemon { };
> +    mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };

Well, the -wrapped one is double-wrapped adding only mate-control-center that would cause infinite recursion otherwise
