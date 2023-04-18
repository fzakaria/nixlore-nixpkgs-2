From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: make faust2sc script available
Date: Tue, 18 Apr 2023 14:48:20 +0000
Message-ID: <224395.rc1170154502@nixpkgs.nixlore.dev>
In-Reply-To: <224395.rc1167631930@nixpkgs.nixlore.dev>
References: <224395@nixpkgs.nixlore.dev> <224395.rc1167631930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224395#discussion_r1170154502
X-GitHub-Login: SuperSandro2000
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

If I removed or formatted something wrong, please ignore that part. I didn't test that.

Not that nice if meta is added implicit but if that is correct sure, we can keep it.
