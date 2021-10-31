From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:28:44 +0000
Message-ID: <144037.rc739891874@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887293@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739891874
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      # - Vertex and fragment shaders under GNU/GPLv2 and later
> +      # - Images (png, ico) with not clear license
> +      # - Audio files (wav, ogg) with not clear license
> +      license = licenses.unfree;
> +    };
> +  };
> +
> +  unwrappedName = "${pname}-unwrapped";

I removed `phases` completely (as suggested above) and added `postInstall` section (I’ve seen this phase added in other modules).

``` nix
  postInstall = ''
    set -eu || exit
    wrapProgram "$out/bin/MarbleMarcher" \
      --run ${lib.escapeShellArg "cd -- ${lib.escapeShellArg assets}"}
  '';
```

It seems it isn’t evaluated at all.

``` console
$ nix-build -E 'with import ./. { config.allowUnfree = true; }; MarbleMarcher' -o result-MM
/nix/store/0p1sg3gcibdn3i49d0qlwg6818i8ri42-MarbleMarcher-git-2019-04-22
$ file result-MM/bin/MarbleMarcher
result-MM/bin/MarbleMarcher: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

It’s the original binary whilst it supposed to be a text file with few lines of shell code. If I move

``` sh
    wrapProgram "$out/bin/MarbleMarcher" \
      --run ${lib.escapeShellArg "cd -- ${lib.escapeShellArg assets}"}
```

At the end of `installPhase` it fails with:

> /nix/store/86jcaqj8fsf45b0py66fcdi3rfyz47sg-hook/nix-support/setup-hook: line 109: flagsBefore: unbound variable

But I think I see why now. `wrapProgram` isn’t designed with `set -u` in mind and doesn’t check for the name typos.
