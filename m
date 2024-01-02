From: "barrelful" <barrelful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman rootless startup: missing dependency in systemd PATH
Date: Tue, 02 Jan 2024 10:45:18 +0000
Message-ID: <138423.c1873866230@nixpkgs.nixlore.dev>
In-Reply-To: <138423@nixpkgs.nixlore.dev>
References: <138423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138423#issuecomment-1873866230
X-GitHub-Login: barrelful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Podman cannot be used with the package only, configuration around it is required: https://search.nixos.org/options?channel=23.05&show=virtualisation.podman.enable
> 
> This issue is for NixOS I believe. On Debian, you would need to write a module yourself or use a Debian package (`.deb`) instead.
> 
> From the module, you would need to install it this way:
> 
> ```nix
> (pkgs.podman.override {
>   extraPackages = [
>     # setuid shadow
>     "/run/wrappers"
>   ]
> })
> ```
> 
> Not sure what is the minimum config to get it running and if `/run/wrappers` is what it is called in Debian, but that's the solution to this issue.

This is sad, I am also using nix package manager on Debian.. but I do not have knowledge to write a module, from what I understood of nix package manager it should be able to have packages working independent of OS, in really I do not see this happening in the example of this issue. Btw I also tried on Mac M1 ARM, same issue on MacOS, this is a pain.

It also noticed there is no word from the maintainers on this issue..
@adisbladis @saschagrunert @vdemeester @zowoq do you think you could help us?
