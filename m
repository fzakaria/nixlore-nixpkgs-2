From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Tue, 12 Oct 2021 23:32:37 +0000
Message-ID: <141400.rc727582817@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc727489920@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc727489920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r727582817
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +249,51 @@ rec {
> [...]
> +        ${text}
> +      '';
> +
> +      checkPhase = if checkPhase == null then ''
> +        ${stdenv.shell} -n $out/bin/${name}
> +        ${shellcheck}/bin/shellcheck $out/bin/${name}
> +      ''
> +      else checkPhase;

The exact same thing you would do in a "normal" `mkDerivation`:
```Nix
{ pkgs ? import ./. { } }:
let
  showNixOs =
    { writeShellApplication
    , curl
    , w3m
    }: writeShellApplication {
      name = "show-nixos-org";

      runtimeInputs = [ curl w3m ];

      text = ''
        curl -s 'https://nixos.org' | w3m -dump -T text/html
      '';
    };
  showNixOsPkg = pkgs.callPackage showNixOs { };
in
  showNixOsPkg.overrideAttrs (old: {
    checkPhase = (old.checkPhase or "") + ''
      echo 'Extra check step!'; exit 1
    '';
  })
```

i.e. use `overrideAttrs`
