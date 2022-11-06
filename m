From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenJDK: init 19.0.1
Date: Sun, 06 Nov 2022 05:43:22 +0000
Message-ID: <199802.rc1014772459@nixpkgs.nixlore.dev>
In-Reply-To: <199802.patch.e7cfa26a8684@nixpkgs.nixlore.dev>
References: <199802@nixpkgs.nixlore.dev> <199802.patch.e7cfa26a8684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199802#discussion_r1014772459
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/19.nix b/pkgs/development/compilers/openjdk/openjfx/19.nix
> @@ -0,0 +1,123 @@
> [...]
> +  };
> +
> +in makePackage {
> +  pname = "openjfx-modular-sdk";
> +
> +  gradleProperties = ''
> +    COMPILE_MEDIA = true
> +    COMPILE_WEBKIT = false

Is there any chance to enable this? JabRef uses webkit and currently uses the lib from maven with a hack.

https://github.com/NixOS/nixpkgs/blob/5a38d85664a26d71fa9a1eb404035c71a8d3d870/pkgs/applications/office/jabref/default.nix#L119
