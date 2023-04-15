From: "olafklingt" <olafklingt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: make faust2sc script available
Date: Sat, 15 Apr 2023 20:30:52 +0000
Message-ID: <224395.rc1167634399@nixpkgs.nixlore.dev>
In-Reply-To: <224395.rc1167631930@nixpkgs.nixlore.dev>
References: <224395@nixpkgs.nixlore.dev> <224395.rc1167631930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224395#discussion_r1167634399
X-GitHub-Login: olafklingt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2supercollider.nix b/pkgs/applications/audio/faust/faust2supercollider.nix
> @@ -0,0 +1,26 @@
> [...]
> +    # export parts of the build environment
> +    for script in "$out"/bin/*; do
> +       wrapProgram "$script" \
> +        --set SUPERCOLLIDER_HEADERS "${supercollider}/include/SuperCollider/" \
> +         --prefix PATH : "$PATH"
> +     done
> +   '';
> +})

removing the brackets passes the main attribute set not to mkDerivation
