From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Fri, 24 Feb 2023 04:31:21 +0000
Message-ID: <207050.c1442795871@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1442795871
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have done some more digging on this, it seems more difficult than I initially thought. From what I know, `%t` cannot simply be used with system services since it always evaluates to `/run` unless `$XDG_RUNTIME_DIR` is set, which it never is when running a systemd service on system level, even when a `serviceConfig.User` is set. The variable is usually provided by `pam_systemd` which does not apply here.
> 
> `XDG_RUNTIME_DIR` usually evaluates to `/var/run/$(id -u)`, but we cannot simply set it in the `Environment` section of the service config since that does not evaluate commands.
> 
> We cannot run it with `DynamicUser=yes` either, since it prevents uid mappings, which causes chown to fail inside the container, see [containers/podman#12424](https://github.com/containers/podman/issues/12424)
> 
> We could run it as a proper user service, with lingering, but that falls outside of the domain of nixos and should be done by home manager.
> 
> I am currently digging through this follow-up issue [containers/podman#12778](https://github.com/containers/podman/issues/12778) to see if I can get it to run, but it will require some more drastic changes to the nixos module than just adding a script arg for `%t`.

Would it be feasible to have a script that evaluates the XDG_RUNTIME_DIR for `preStart`, `script`, `preStop`, etc.?

For my, in progress pod module I have something like this:

```nix
runDirSetup = ''                                                                                                        
    if [ -z ''${XDG_RUNTIME_DIR} ]; then                                                                                  
        export XDG_RUNTIME_DIR="/run/";                                                                                   
    fi                                                                                                                    
  '';
...
script = runDirSetup + (concatStringsSep " \\\n  " ([                                                                 
      "exec ${cfg.backend} pod create"                                                                                    
      "--name=${escapedName}"                                                                                             
      "--pod-id-file=${podPID}"                                                                                           
      "--replace"                                                                                                         
    ] ++ map escapeShellArg pod.extraOptions                                                                              
    ++ (if pod.enableInfra then ([                                                                                        
      "--infra-conmon-pidfile=$XDG_RUNTIME_DIR/${escapedName}-infra.pid"                                                  
      (if (pod.infraImage == "") then "" else "--infra-image=${pod.infraImage}")                                          
      "--infra-name=${escapedName}-infra"                                                                                 
    ] ++ (map (p: "-p ${p}") pod.ports)                                                                                   
    ++ (map (v: "-v ${v}") pod.volumes)) else [                                                                           
      ""                                                                                                                  
    ])                                                                                                                    
    ++ ["--infra=${lib.trivial.boolToString pod.enableInfra}"]                                                            
    ));
```
Which I use in tandom with RunTimeDirectory so that the end path ends up as:
/var/run/$RuntimeDirectory/

I will test this soon, just a matter of finding time. Does this seem reasonable?

Related issue was useful https://github.com/containers/podman/issues/12778
