From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 18:14:51 +0000
Message-ID: <152733.rc777239556@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc777212745@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc777212745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777239556
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    xvfb-run
> +  ];
> +
> +  preCheck = let
> +    gds = gsettings-desktop-schemas;

Even if there was a way to reference the current derivation, like `self`(hypothtically) it would look something like this:
```nix
{
  preCheck = let
    genXdgPath = pkg: "${pkg}/share/gsettings-schemas/${pkg.name}";
    xdgPaths = paths: lib.concatMapStringsSep ":" genXdgPath paths;
    self = { outPath = "$out"; name = "${pname}-${version}"; };
  in ''
    export HOME=$TMPDIR
    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gsettings-desktop-schemas gtk3 self]}
  '' + lib.optionalString (!faacSupport) ''
    substituteInPlace tests/testcases/integration.py --replace \
      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
      "for encoder in ['fdkaacenc', 'avenc_aac']:"
  '';
}
```
Which isn't really any more clear than the current:
```nix
{
  preCheck = let
    gds = gsettings-desktop-schemas;
  in ''
    export HOME=$TMPDIR
    addToSearchPath XDG_DATA_DIRS "${gds}/share/gsettings-schemas/${gds.name}"
    addToSearchPath XDG_DATA_DIRS "${gtk3}/share/gsettings-schemas/${gtk3.name}"
    addToSearchPath XDG_DATA_DIRS "$out/share/gsettings-schemas/${pname}-${version}"
  '' + lib.optionalString (!faacSupport) ''
    substituteInPlace tests/testcases/integration.py --replace \
      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
      "for encoder in ['fdkaacenc', 'avenc_aac']:"
  '';
}
```
And we don't have a `self` to use, so we have to use `{ outPath = "$out"; name = "${pname}-${version}"; }`, which just doesn't look good, and as we both know programming is all about aesthetics.
