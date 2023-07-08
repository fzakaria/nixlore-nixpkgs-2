From: "ldub" <ldub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Sat, 08 Jul 2023 00:03:15 +0000
Message-ID: <223144.c1626374628@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#issuecomment-1626374628
X-GitHub-Login: ldub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the derivation below to work but still trying to figure out a postInstall version like you said above. When i tried that last night nix had to rebuild the world to get my example program using writeArgbashShellApplication to build, and it failed to build perl (log: https://gist.github.com/ldub/f19338a0bade0c94db696efd074cf127). will update here if i can get that to work 

```nix
  writeArgbashShellApplication =
    { name
    , text
    , runtimeInputs ? [ ]
    , checkPhase ? null
    }:
    let
      template = writeText "template.m4" text;
    in
    stdenv.mkDerivation {
      inherit name;
      buildInputs = [ argbash ] ++ runtimeInputs;
      src = template;

      builder = writeText "builder.sh" ''
        source $stdenv/setup
        cp $src template.m4
        argbash -o $out template.m4

        # modify the script to add shebang and other shell options
        echo "#!${runtimeShell}" > $out.tmp
        echo "set -o errexit" >> $out.tmp
        echo "set -o nounset" >> $out.tmp
        echo "set -o pipefail" >> $out.tmp
        ${lib.optionalString (runtimeInputs != [ ]) ''
          echo "export PATH=\"${lib.makeBinPath runtimeInputs}:\$PATH\"" >> $out.tmp
        ''}
        cat $out >> $out.tmp
        mv $out.tmp $out

        # make the script executable
        chmod +x $out
      '';

      checkPhase =
        if checkPhase == null then ''
          runHook preCheck
          ${stdenv.shellDryRun} "$out"
          # use shellcheck which does not include docs
          # pandoc takes long to build and documentation isn't needed for in nixpkgs usage
          ${lib.getExe (haskell.lib.compose.justStaticExecutables shellcheck.unwrapped)} "$out"
          runHook postCheck
        ''
        else checkPhase;
    };
```
