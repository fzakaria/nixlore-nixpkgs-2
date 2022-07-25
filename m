From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: "Cannot find 'parted' in path" when creating volume
Date: Mon, 25 Jul 2022 18:32:03 +0000
Message-ID: <182835.c1194457178@nixpkgs.nixlore.dev>
In-Reply-To: <182835@nixpkgs.nixlore.dev>
References: <182835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182835#issuecomment-1194457178
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried to add parted manually using and overriding the package in the libvirtd module:
> 
> ```nix
>   libvirt = pkgs.libvirt.overrideAttrs (old: {
>     buildInputs = old.buildInputs ++ [ pkgs.parted ];
>   });
> ```
> 
> but this did not fix the issue.

That won't work, it seems like we need to wrap `virsh` to include `parted` in its `PATH`. I'll take a look.
