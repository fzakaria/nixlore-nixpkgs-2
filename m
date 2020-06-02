From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 5.5.1 -> 6.0.0
Date: Tue, 02 Jun 2020 22:00:55 +0000
Message-ID: <89216.rc434199570@nixpkgs.nixlore.dev>
In-Reply-To: <89216.patch.e1c3bbfdc844@nixpkgs.nixlore.dev>
References: <89216@nixpkgs.nixlore.dev> <89216.patch.e1c3bbfdc844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89216#discussion_r434199570
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/flacon/default.nix b/pkgs/applications/audio/flacon/default.nix
> @@ -21,12 +19,23 @@ stdenv.mkDerivation rec {
> [...]
> +          flac
> +          opusTools
> +          vorbis-tools
> +          mp3gain
> +          lame
> +          wavpack
> +          vorbisgain
> +        ]

Would make sense to move this to a separate attribute, like:
```
stdenv.mkDerivation {
  bin_path = lib.makeBinPath [
    # ...
  ];
  postInstall = ''
    wrapProgram $out/bin/flacon \
      --prefix PATH : "$bin_path"
  '';
}
```
Notice that this uses `$bin_path` the environment variable, not the Nix string interpolation `${bin_path}`. This allows for overriding like `flacon.overrideAttrs (_: { bin_path = /* ... */; })` to work.
