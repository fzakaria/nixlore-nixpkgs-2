From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 01 Nov 2020 11:02:26 +0000
Message-ID: <102341.rc515607248@nixpkgs.nixlore.dev>
In-Reply-To: <102341.patch.af69f939639f@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.patch.af69f939639f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r515607248
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
> @@ -45,59 +48,55 @@ in
> [...]
> +    pkgconfig
> +    properties-cpp
> +    protobuf
> +    protobufc
> +    SDL2
> +    SDL2_image
> +    systemd
>    ];

I am not sure about the build inputs. I do not think they were separated correctly before, but I think some of them should still be moved to nativeBuildInputs. Are the snapcraft build-packages/stage-packages dependencies listed here https://github.com/anbox/anbox/blob/7f1bfaf90de1f808d4ce8f49ef050120c5c8d1ef/snap/snapcraft.yaml#L262-L310 analogous to nativeBuildInputs/buildInputs? Is there a way to sandbox dependencies of a Nix package at run time to test this or do you just have to know? I see at least pkgconfig I am sure is a nativeBuildInput.
