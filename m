From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 29 Jul 2025 07:41:23 +0000
Message-ID: <225743.c3131103186@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3131103186
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi,
> > I recently updated my flake to follow the latest nixpkgs-unstable, and then found that wireplumber is crashing because it cannot find IPA. Below is the error messages acquired from journalctl -ru wireplumber:
> 
> I noticed the same. Changed my configuration.nix to:
> 
> ```
>   services.pipewire = {
>     enable = true;
>     wireplumber.enable = true;
>     # Use older pipewire packages
>     package = inputs.older-pipewire.legacyPackages.${pkgs.system}.pipewire;
>     wireplumber.package = inputs.older-pipewire.legacyPackages.${pkgs.system}.wireplumber;
>   };
> ```
> 
> Where `older-pipewire.url = "github:NixOS/nixpkgs/2631b0b7abcea6e640ce31cd78ea58910d31e650";` fixed the issue again. I don't know exactly where the pipewire has broke, but this was the last rev where it worked for me.

Is it due to https://github.com/NixOS/nixpkgs/pull/413591 ?
Does https://github.com/NixOS/nixpkgs/pull/427606 fix the regression?
