From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Tue, 19 Mar 2024 21:08:11 +0000
Message-ID: <160923.c2008138825@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-2008138825
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For anyone with the KDE/vscodeFHS issue. I think you can fix it with some of the suggestions here. Remember to restart your PC after updating the portal settings.
> 
> What worked for me was
> 
>     * Add this to your system nix configs
>       ```nix
>       xdg.portal = {
>           enable = true;
>           xdgOpenUsePortal = true;
>         };
>       ```
> 
>     * Install `xdg-utils` with home-manager

Assuming that this option works in most/all use cases and doesn't break anything:

1. Should this be considered fixed and the issue closed?
2. This should probably be prioritized as either a default inclusion in the sample system Nix config for graphical systems (at _least_ if you're using the KDE installer?), a default when you enable KDE, or mentioned very clearly in the docs as a recommended option to set. I suspect that'd make for an issue or forum discussion that stands on its own, yeah?
