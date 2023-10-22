From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Sun, 22 Oct 2023 18:48:17 +0000
Message-ID: <188719.c1774169734@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1774169734
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had another go at this, and I've managed to get my USB Coral TPU working with frigate and libedgetpu!

I've packaged libedgetpu in my NUR, based on the flake above: https://github.com/graham33/nur-packages/blob/master/pkgs/libedgetpu/default.nix. The only things I've really changed are to bump the version of Tensorflow slightly (just to 2.7.4, I'm not sure how much later libedgetpu would be compatible with), and to add the udev rules in the installation.

Here's an abridged version of my NixOS config:

```
let                                                                                                                                                                                                                                     
  inherit (pkgs.nur.repos.graham33) libedgetpu;                                                                                                                                                                                         
in {  
  ...
  services.frigate = {                                                                                                                                                                                                                  
    enable = true;                                                                                                                                                                                                                      
    ...                                                                                                                                                                                                     
    settings = {                                                                                                                                                                                                                        
      detectors = {                                                                                                                                                                                                                     
        coral = {                                                                                                                                                                                                                       
          type = "edgetpu";                                                                                                                                                                                                             
          device = "usb";                                                                                                                                                                                                               
        };                                                                                                                                                                                                                              
      };                             
  };                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                        
  systemd.services.frigate.environment.LD_LIBRARY_PATH = "${libedgetpu}/lib";                                                                                                                                                           
  systemd.services.frigate.serviceConfig = {                                                                                                                                                                                            
    SupplementaryGroups = "plugdev";                                                                                                                                                                                                    
  };                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                        
  services.udev.packages = [ libedgetpu ];                                                                                                                                                                                              
  users.groups.plugdev = {};  
```

Then I get the magic lines in the frigate logs!:

```
[2023-10-22 19:42:01] frigate.detectors.plugins.edgetpu_tfl INFO    : Attempting to load TPU as usb
...
[2023-10-22 19:42:04] frigate.detectors.plugins.edgetpu_tfl INFO    : TPU found
```
