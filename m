From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 22:08:59 +0000
Message-ID: <108562.rc558618696@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558618696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/wrap.sh b/pkgs/development/interpreters/octave/wrap.sh
> @@ -0,0 +1,131 @@
> [...]
> +
> +        # Inspect the propagated inputs (if they exist) and recur on them.
> +        local prop="$dir/nix-support/propagated-build-inputs"
> +        if [ -e $prop ]; then
> +        for new_path in $(cat $prop); do
> +            _addToOctavePath $new_path
> +        done
> +    fi

```suggestion
    if [ -n "${octavePathsSeen[$dir]}" ]; then return; fi

    octavePathsSeen[$dir]=1
    # addToSearchPath is defined in stdenv/generic/setup.sh. It has the effect
    # of calling `export X=$dir/...:$X`.
    addToSearchPath program_PATH $dir/bin

    # Inspect the propagated inputs (if they exist) and recur on them.
    local prop="$dir/nix-support/propagated-build-inputs"
    if [ -e $prop ]; then
      for new_path in $(cat $prop); do
        _addToOctavePath $new_path
      done
    fi
```
