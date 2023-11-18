From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GoatCounter
Date: Sat, 18 Nov 2023 20:52:20 +0000
Message-ID: <245902.c1817639144@nixpkgs.nixlore.dev>
In-Reply-To: <245902@nixpkgs.nixlore.dev>
References: <245902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245902#issuecomment-1817639144
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have tried to create an overlay for it using `buildGoModule`:
```Nix
self: super:

{
  goatcounter = super.callPackage (
    { pkgs, lib, buildGoModule, fetchFromGitHub }:

    buildGoModule rec {
      pname = "goatcounter";
      version = "2.4.1";

      src = fetchFromGitHub {
        owner = "arp242";
        repo = pname;
        rev = "v${version}";
        sha256 = "sha256-L4310L+L2Qn8NkRMqze7KNwZ18LXz8PAoXCCpYa5J4I=";
      };

      vendorSha256 = "sha256-nKfqZ5hGGVLBY/hnJJPCrS/9MlGoR2MWFUWDnpwWgyM=";
    }
  ) {};
}
```

Unfortunately the build fails with the following log:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/g4yx979f6wqnnnyx7k0qm329m6lq9am8-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage .
Building subPackage ./acme
Building subPackage ./bgrun
main module (zgo.at/goatcounter/v2) does not contain package zgo.at/goatcounter/v2/bgrun
```

I do not have a lot of insights into `buildGoModule` or go builds in general, but I'd guess it has something to do with [these lines](https://github.com/arp242/goatcounter/blob/b4126b7165aa65a17353e06ef0b7bf7127d76004/go.mod#L49). Maybe someone with more experience around go packaging can help?
