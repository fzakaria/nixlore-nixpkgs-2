From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenJDK: init 19.0.1
Date: Mon, 07 Nov 2022 00:18:58 +0000
Message-ID: <199802.rc1014920965@nixpkgs.nixlore.dev>
In-Reply-To: <199802.rc1014772459@nixpkgs.nixlore.dev>
References: <199802@nixpkgs.nixlore.dev> <199802.rc1014772459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199802#discussion_r1014920965
X-GitHub-Login: jerith666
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

I gave it a shot, but it's sort of tangled up with the mystery of the `sha256-dV7/...` hash a few lines above.  Even if I enable this for the `deps`, the output hash doesn't change!  So, the gradle build must be storing the things it fetches somewhere ad-hoc ... and so the main JavaFX build still tries & fails to fetch them.  :-/

linking explicitly to #162064 as well, as there's some discussion of this issue there too.  I'm afraid I don't have any more ideas on this front.  :(
