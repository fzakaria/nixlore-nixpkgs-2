From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TigerVNC: .vncserver-wrapped: couldn't find "xinit" on your PATH.
Date: Sat, 16 Jan 2021 09:06:38 +0000
Message-ID: <109500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109500
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tigervnc does not start due to ".vncserver-wrapped: couldn't find "xinit" on your PATH."

I have this in my NixOS configuration.nix:
```
   systemd.services."tigervnc-server" =                                                                                            
   { description = "TigerVNC Server";                                                                                              
                                                                                                                                   
     wantedBy = [ "multi-user.target" ];                                                                                           
                                                                                                                                   
     serviceConfig =                                                                                                               
     { StandardError = "journal";                                                                                                  
       ExecStart = ''                                                                                                              
         ${pkgs.bash}/bin/bash -c 'source ${config.system.build.setEnvironment} ; \                                                
                   exec $SHELL --login -c "exec ${pkgs.tigervnc}/bin/vncserver :5"'                                                
       '';                                                                                                                         
       Type = "forking";                                                                                                           
       User = "milan";                                                                                                             
       Restart = "always";                                                                                                         
       RestartSec = "10s";                                                                                                         
     };                                                                                                                            
   };                                                                                                                              
```

I have xorg enabled:

```
# Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "us";
  services.xserver.windowManager.i3.enable = true;
```

It is server without monitor connected.

Worked good until last update. I am on channel: `nixos https://nixos.org/channels/nixos-20.09`

It doesn't start even from command line if I install it with nix-shell -p tigervnc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109500
