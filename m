From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Wed, 19 Aug 2020 12:29:56 +0000
Message-ID: <91766.rc472991242@nixpkgs.nixlore.dev>
In-Reply-To: <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r472991242
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    # As far as I can see, they are just to make sure that the types can fit
> +    # in the word length, but this check was written when 64 bits weren't a
> +    # possibility and didn't take that into account,
> +    # so although the types do fit, the checks fail.
> +    # Indeed, the program seems to work well on 64 bits.
> +    # More info here:
> +    # https://github.com/Mdashdotdashn/LittleGPTracker/issues/4
> +    sed -i '126,147d' sources/Externals/Soundfont/DATATYPE.H

I'd prefer this to be a patch instead, so the build breaks more obviously when that file is updated.
