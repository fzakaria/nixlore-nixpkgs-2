From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: init at 0.5.2
Date: Fri, 22 Sep 2023 08:41:36 +0000
Message-ID: <252989.rc1334081215@nixpkgs.nixlore.dev>
In-Reply-To: <252989.patch.6e74f0d8fd48@nixpkgs.nixlore.dev>
References: <252989@nixpkgs.nixlore.dev> <252989.patch.6e74f0d8fd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252989#discussion_r1334081215
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/supersonic/default.nix b/pkgs/applications/audio/supersonic/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-6Yp5OoybFpoBuIKodbwnyX3crLCl8hJ2r4plzo0plsY=";
> +
> +  nativeBuildInputs = with pkgs; [ pkg-config copyDesktopItems ];
> +
> +  # go-glfw doesn't support both X11 and Wayland in single build
> +  tags = "" + lib.optionalString forceWayland "wayland";

`tags` can be a list

```
tags = lib.optionals forceWayland [ "wayland" ]
```
