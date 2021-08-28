From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 28 Aug 2021 11:19:42 +0000
Message-ID: <95903.c907612133@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-907612133
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  TL; DR: Issue with `nix-darwin` which is not in the scope of this ticket.
> 
>  For some reason my nix is considering `x86_64` whenever I apply my nix-flake and not `arm64` as expected  Did anyone stumble upon this odd issue? (edit: see bottom of post, think I found the culprit...)
> 
> Checked the architecture using `uname -m` on my terminal (plain Terminal App):
> 
> ```
> $ uname -m
> arm64
> ```
> 
> Added a custom `system.activationScripts.postUserActivation.text` to echo `uname -m`:
> 
> ```
> {
>   system.activationScripts.postUserActivation.text = ''
>     echo "What is my CPU?"
>     uname -m
>   '';
> }
> ```
> 
> Build and apply my flake:
> 
> ```
> $ nix --version
> nix (Nix) 2.4pre20210601_5985b8b
> $ nix build .#darwinConfigurations.personal-macos.system
> $ ./result/sw/bin/darwin-rebuild switch --flake .#work-macos
> ...
> What is my CPU?
> x86_64
> ...
> ```
> 
> The impact: I have some issues using `Homebrew` integration with nix-darwin and my binaries are not in the correct architecture (they are in `Mach-O 64-bit executable x86_64`).
> 
> As suggested I also set the `system` and `extra-platforms`:
> 
> ```
> $ cat /etc/nix/nix.conf
> # WARNING: this file is generated from the nix.* options in
> # your NixOS configuration, typically
> # /etc/nixos/configuration.nix.  Do not edit it!
> 
> max-jobs = auto
> cores = 0
> sandbox = false
> 
> substituters = https://cache.nixos.org/
> trusted-substituters = 
> trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
> require-sigs = true
> trusted-users = root
> allowed-users = *
> experimental-features = nix-command flakes
> system = aarch64-darwin
> extra-platforms = aarch64-darwin x86_64-darwin 
> ```
> 
> #### Edit: arrrghhh:
> ```
> $ file /Users/brunohenriques/.nix-profile/bin/nix
> /Users/brunohenriques/.nix-profile/bin/nix: Mach-O 64-bit executable x86_64
> ```
> 
> So.. my nix executable is running on Rosetta, so this means I need to reinstall Nix to ensure that runs on Apple Native... 
> 
> #### Update2:
> Reinstalled Nix and renders the same result:
> 
> ```
> $ uname -m      
> arm64
> $ where nix
> /Users/brunohenriques/.nix-profile/bin/nix
> $ file /Users/brunohenriques/.nix-profile/bin/nix
> /Users/brunohenriques/.nix-profile/bin/nix: Mach-O 64-bit executable arm64
> ```
> 
> Any ideas?
> 
> #### Last Update
> Issue with nix-darwin which is out-of-scope of this ticket.

I'd suggest posting that to https://github.com/LnL7/nix-darwin/issues/334
