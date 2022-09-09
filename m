From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.4.2 -> 2.5.0
Date: Fri, 09 Sep 2022 17:25:32 +0000
Message-ID: <190138.c1242260504@nixpkgs.nixlore.dev>
In-Reply-To: <190138@nixpkgs.nixlore.dev>
References: <190138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190138#issuecomment-1242260504
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I think a lot of people are waiting for this, here's a slightly hacky drop-in section for getting prusa-slicer 2.5.0 right now.

```nix
   (prusa-slicer.overrideAttrs (old: {
        src = fetchFromGitHub {
          owner = "prusa3d";
          repo = "PrusaSlicer";
          sha256 = "sha256-wLe+5TFdkgQ1mlGYgp8HBzugeONSne17dsBbwblILJ4=";
          rev = "version_2.5.0";    
        };                                         
        buildInputs = old.buildInputs ++ [(        
          pkgs.opencascade-occt.overrideAttrs (old: rec {
            version = "7.6.2";                     
            commit = "V${builtins.replaceStrings ["."] ["_"] version}";
            src = fetchurl {                       
              name = "occt-${commit}.tar.gz";      
              url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
              sha256 = "sha256-n3KFrN/mN1SVXfuhEUAQ1fJzrCvhiclxfEIouyj9Z18=";
            };                                     
          })                                       
        )];
      }))
```
