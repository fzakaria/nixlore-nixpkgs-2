From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-instrument: fix build
Date: Mon, 10 May 2021 10:16:08 +0000
Message-ID: <122329.rc629239519@nixpkgs.nixlore.dev>
In-Reply-To: <122329.patch.efa592be358d@nixpkgs.nixlore.dev>
References: <122329@nixpkgs.nixlore.dev> <122329.patch.efa592be358d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122329#discussion_r629239519
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-instrument.nix b/pkgs/development/compilers/elm/packages/elm-instrument.nix
> @@ -14,6 +14,13 @@ mkDerivation {
> [...]
>    };
> +  patches = [
> +    (fetchpatch {
> +      name = "update-optparse-applicative.patch";
> +      url = "https://github.com/mdevlamynck/elm-instrument/commit/c548709d4818aeef315528e842eaf4c5b34b59b4.patch";
> +      sha256 = "0ln7ik09n3r3hk7jmwwm46kz660mvxfa71120rkbbaib2falfhsc";
> +    })
> +  ];

just to keep it consistent with most other places where we need this in nixpkgs - can you please add a comment with url to PR above the call to `fetchpatch`? It just makes it ever so slightly simpler to track the status upstream.
