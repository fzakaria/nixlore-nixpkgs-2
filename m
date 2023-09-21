From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 07:40:15 +0000
Message-ID: <256433.c1729024835@nixpkgs.nixlore.dev>
In-Reply-To: <256433@nixpkgs.nixlore.dev>
References: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433#issuecomment-1729024835
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what do you mean.

```
{ lib                                                                                                                                                                                                                                        
, localSystem, crossSystem, config, overlays, crossOverlays ? []                                                                                                                                                                             
}:                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                             
assert crossSystem == localSystem;                                                                                                                                                                                                           
                                                                                                                                                                                                                                             
let                                                                                                                                                                                                                                          
  overlaysNew = [                                                                                                                                                                                                                            
    (self: super: {                                                                                                                                                                                                                          
      default-gcc-version = 10;                                                                                                                                                                                                              
    })                                                                                                                                                                                                                                       
  ] ++ overlays;                                                                                                                                                                                                                             
  bootStages = import ../. {                                                                                                                                                                                                                 
    inherit lib localSystem crossSystem;# overlays;                                                                                                                                                                                          
    overlays = overlaysNew;                                                                                                                                                                                                                  
    # Remove config.replaceStdenv to ensure termination.                                                                                                                                                                                     
    config = builtins.removeAttrs config [ "replaceStdenv" ];                                                                                                                                                                                
  };                                                                                                                                                                                                                                         
                                                                                                                                                                                                                                             
in bootStages ++ [                                                                                                                                                                                                                           
                                                                                                                                                                                                                                             
  # Additional stage, built using custom stdenv                                                                                                                                                                                              
  (vanillaPackages: {                                                                                                                                                                                                                        
    inherit config;                                                                                                                                                                                                                          
    overlays = overlaysNew;                                                                                                                                                                                                                  
    stdenv =                                                                                                                                                                                                                                 
      assert vanillaPackages.hostPlatform == localSystem;                                                                                                                                                                                    
      assert vanillaPackages.targetPlatform == localSystem;                                                                                                                                                                                  
      config.replaceStdenv { pkgs = vanillaPackages; };                                                                                                                                                                                      
  })                                                                                                                                                                                                                                         
                                                                                                                                                                                                                                             
]     
```

If I add only to vanillaPackages at the end, it does have no effect apparently. If I add to bootStages, it'll recompile the world as you find unnecessary. (it'll require a libgcc fix too)
