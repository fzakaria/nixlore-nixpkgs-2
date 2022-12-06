From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mame: refactor
Date: Tue, 06 Dec 2022 20:29:59 +0000
Message-ID: <204370.rc1041427540@nixpkgs.nixlore.dev>
In-Reply-To: <204370.patch.9a7e20255be1@nixpkgs.nixlore.dev>
References: <204370@nixpkgs.nixlore.dev> <204370.patch.9a7e20255be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204370#discussion_r1041427540
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -109,17 +105,15 @@ stdenv.mkDerivation rec {
> [...]
> -    ./emuopts.patch
> +    # by default MAME assumes that paths with stock resources are relative and
> +    # that you run MAME changing to install directory, so we add absolute paths
> +    # here
> +    (substituteAll {
> +      mamePath = "$out/opt/mame";
> +      src = ./001-use-absolute-paths.diff;
> +    })

This doesn't work. This is part of the result file:

```
        { OPTION_HASHPATH ";hash_directory;hash",            "hash;$out/opt/mame/hash",      core_options::option_type::STRING,     "path to software definition files" },
        { OPTION_SAMPLEPATH ";sp",                           "samples;$out/opt/mame/samples",   core_options::option_type::STRING,     "path to audio sample sets" },
        { OPTION_ARTPATH,                                    "artwork;$out/opt/mame/artwork",   core_options::option_type::STRING,     "path to artwork files" },
```

Also, `placeholder "out"` doesn't work in this case because of issue https://github.com/NixOS/nixpkgs/issues/135438.
