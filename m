From: "jason-m" <jason-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When booting old generation, nix-env --list-generations has wrong "current"
Date: Wed, 03 Jul 2024 14:14:34 +0000
Message-ID: <163936.c2206234512@nixpkgs.nixlore.dev>
In-Reply-To: <163936@nixpkgs.nixlore.dev>
References: <163936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163936#issuecomment-2206234512
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even if you do a` /run/current-system/bin/switch-to-configuration switch `or `/run/current-system/bin/switch-to-configuration boot `
it still is not reflected in nixos-rebuild list-generations, and at this point is no longer temporary 

`nixos-rebuild boot --rollback ` only lets you roll back to current generation - 1 which in many cases is not the generation you want to roll back too. 

so it seems the only way to roll back AND have the generations output correct is to manually switch what generation is shown as current via 
```
nix-env --switch-generation N -p /nix/var/nix/profiles/system
/nix/var/nix/profiles/system/bin/switch-to-configuration switch 
```

or if you've already booted the new generation in via the boot manager setting it as current with just 
```
nix-env --switch-generation N -p /nix/var/nix/profiles/system
/nix/var/nix/profiles/system/bin/switch-to-configuration boot
```


this seems like it should be considered an issue still since its not really intuitive or consisten with the 'its not permanent' reasoning for not having the output updated
