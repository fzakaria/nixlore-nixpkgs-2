From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS power.ups module does not generate all needed config files
Date: Tue, 02 Mar 2021 22:19:29 +0000
Message-ID: <91681.c789261311@nixpkgs.nixlore.dev>
In-Reply-To: <91681@nixpkgs.nixlore.dev>
References: <91681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91681#issuecomment-789261311
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed this should be more discoverable.  Perhaps at least `upsd.conf` could be defaulted to empty and written, since I seem to be getting away without anything in there.

In case it helps anyone, I got it working with something like this:
```
  systemd.services.upsd.preStart = let                                                                                                                                                                                                 
    upsd-conf = pkgs.writeText "upsd.conf" "";                                                                                                                                                                                                                                                                                                                                                                                    
  in ''                                                                                                                                                                                                                                
    mkdir -p $NUT_STATEPATH                                                                                                                                                                                                            
    chmod 700 $NUT_STATEPATH                                                                                                                                                                                                           
    mkdir -p /etc/nut                                                                                                                                                                                                                  
    ln -sf ${upsd-conf} /etc/nut/upsd.conf                                                                                                                                                                                             
    ln -sf <some secure file> /etc/nut/upsd.users                                                                                                                                                                                           
  '';                                                                                                                                                                                                                                  
                                                                                                                                                                                                                                       
  systemd.services.upsmon.preStart = ''                                                                                                                                                                                                                                
    ln -sf <some secure file> /etc/nut/upsmon.conf                                                                                                                                                                                         
  '';                                                          
```
