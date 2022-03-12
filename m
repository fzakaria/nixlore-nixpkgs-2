From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Sat, 12 Mar 2022 13:30:47 +0000
Message-ID: <163568.rc825302041@nixpkgs.nixlore.dev>
In-Reply-To: <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r825302041
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  # Make NUMBA_CACHE_DIR writable, or RuntimeError: cannot cache function
> +  # '__shear_dense': no locator available
> +  # https://github.com/numba/numba/issues/4032#issuecomment-488102702
> +  checkPhase = ''
> +    export NUMBA_CACHE_DIR="$(mktemp -d)"
> +  '';

```suggestion
  preCheck = ''
    export NUMBA_CACHE_DIR="$(mktemp -d)"
  '';
```

Or else you are overwriting the standard `checkPhase`, so I'm not sure you're running any tests right now like this.
