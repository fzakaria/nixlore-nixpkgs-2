From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 16 Jan 2025 00:31:54 +0000
Message-ID: <234651.rc1917507788@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916804872@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916804872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1917507788
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -730,4 +732,198 @@ rec {
> [...]
> +    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`)
> +
> +    `mkDerivationBase`
> +    : Base build helper, the `mkDerivation`-like build helper to extend
> +
> +    `attrsOverlay`
> +    : An overlay of attribute set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs).
> +    : It is the implementation detail of the result build helper.

Here's a working implementation of a `writeTextFile`-like build helper:
```nix
{
  lib ? import <nixpkgs/lib>,
  stdenvNoCC ? (import <nixpkgs> { }).stdenvNoCC,
}:
lib.extendMkDerivation {
  constructDrv = stdenvNoCC.mkDerivation;
  extendArgs =
    finalAttrs:
    {
      name,
      text,
      destination ? "",
      executable ? false,
      derivationArgs ? { },
    }:
    let
      baseName = baseNameOf finalAttrs.destination;
    in
    {
      inherit
        executable
        destination
        ;
      target = (placeholder "out") + finalAttrs.destination;
      dontUnpack = true;
      dontPatch = true;
      dontConfigure = true;
      dontBuild = true;
      installPhase = ''
        runHook preInstall
        mkdir -p "$(dirname "$target")"

        if [[ -e "$textPath" ]]; then
          mv "$textPath" "$target"
        else
          echo -n "$text" > "$target"
        fi
        if [[ -n "''${executable-}" ]]; then
          chmod +x "$target"
        fi
        runHook postInstall
      '';
      dontFixup = true;
      doInstallCheck = true;
      installCheckPhase = ''
        runHook preInstallCheck
        runHook postInstallCheck
      '';
      dontDist = true;
    }
    // derivationArgs
    // {
      passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
      meta =
        lib.optionalAttrs (finalAttrs.executable && finalAttrs.destination == "/bin/${baseName}") {
          mainProgram = baseName;
        }
        // derivationArgs.meta or { };
    };
  inheritFunctionArgs = false;
  removedArgNames = [
    "derivationArgs"
  ];
}
```
