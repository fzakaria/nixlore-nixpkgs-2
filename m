From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Mon, 23 Aug 2021 22:16:23 +0000
Message-ID: <131526.rc694345521@nixpkgs.nixlore.dev>
In-Reply-To: <131526.rc693884178@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.rc693884178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r694345521
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
> @@ -0,0 +1,94 @@
> [...]
> +    "bin"
> +    "fstbin"
> +    "lmbin"
> +  ];
> +
> +  postPatch = ''
> +    # Replace the shebangs for the various build scripts
> +    patchShebangs .

Oh, I misinterpreted the last review! I've changed it to point to `src` now - I tried being more specific then that but the Makefiles are scattered everywhere and the errors aren't always straightforward when I miss one (some failures seem to be ignored??) so I guess this will have to do.
