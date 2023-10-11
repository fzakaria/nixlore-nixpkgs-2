From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty-0.30.1/lib/kitty/terminfo: command not found
Date: Wed, 11 Oct 2023 15:33:35 +0000
Message-ID: <260427.c1757970573@nixpkgs.nixlore.dev>
In-Reply-To: <260427@nixpkgs.nixlore.dev>
References: <260427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260427#issuecomment-1757970573
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, i alias sudo to doas with `(pkgs.writeScriptBin "sudo" ''exec doas "$@"'')` under `environment.systemPackages = with pkgs; [`. I forgot to mention that, sorry. 

You were right to suspect this to be relevant, because running a command in kitty 0.30.1 with doas works, while running it with "sudo" doesn't:  

```
 ~  sudo nixos-rebuild switch --upgrade-all                        
doas (sperber@nixos) password:
doas: TERMINFO=/nix/store/444jzask4nm2i9vgih417mnfwlzzvd9i-kitty-0.30.1/lib/kitty/terminfo: command not found

 ~  doas nixos-rebuild switch --upgrade-all                  
unpacking channels...
unpacking channels...
unpacking channels...
building Nix...
building the system configuration...
^Cerror: interrupted by the user
Interrupt
```

However, with the previous versions of `kitty` and with `foot` this error was/is not generated. Here is the output of `foot`:

```
 ~  sudo nixos-rebuild switch --upgrade-all                                                                                                       ✔ 
doas (sperber@nixos) password: 
unpacking channels...
unpacking channels...
unpacking channels...
building Nix...
building the system configuration...
^Cerror: interrupted by the user
Interrupt
```

Was maybe something changed in the package, because there is now the error about the missing `terminfo`?

I understand that this is an edge case and may be irrelevant but i switched to wayland today and kitty is giving me trouble by not recognizing key combinations it did under X11 so i'm trying to rule out other reasons for that.
