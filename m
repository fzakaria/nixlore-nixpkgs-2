From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmarkdown: add pandoc as buildInput
Date: Mon, 03 Oct 2022 12:16:15 +0000
Message-ID: <193669.c1265355156@nixpkgs.nixlore.dev>
In-Reply-To: <193669@nixpkgs.nixlore.dev>
References: <193669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193669#issuecomment-1265355156
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo while waiting for this to be merged, I was trying to override the R package like

```
project-stats = final.rPackages.buildRPackage {
            name = "project-stats";
            version = "0.2.0";

            src = ./src;

            # parallel / stats are integrated into recent R
            propagatedBuildInputs = with final.rPackages; [
                 (rmarkdown.overrideAttrs(oa: {
                propagatedBuildInputs = [ pkgs.pandoc ];
              })
              ];
};
```
but it triggers
```
 cannot coerce a function to a string

       at /nix/store/85s8ji792jjwm3b329yn2xa35qakrqkh-source/pkgs/stdenv/generic/make-derivation.nix:254:7:

          253|       depsHostHostPropagated      = lib.elemAt (lib.elemAt propagatedDependencies 1) 0;
          254|       propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
             |       ^
          255|       depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'r-project-stats'

       at /nix/store/85s8ji792jjwm3b329yn2xa35qakrqkh-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'R-4.1.2-wrapper'
```
how does one override a R package to add a buildInput for instance ?
