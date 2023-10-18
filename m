From: "jacobranson" <jacobranson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Wed, 18 Oct 2023 00:15:29 +0000
Message-ID: <119433.c1767388323@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1767388323
X-GitHub-Login: jacobranson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this happens when the `icons` bind mountpoint tries to reference `config.system.path`, which fail to evaluate due to it trying to sort the `config.fileSystems`
> 
> If `config.system.path` doesn't work, then try building a custom env instead, like this:
> 
> ```nix
> aggregatedIcons = pkgs.buildEnv {
>   name = "system-icons";
>   paths = config.environment.systemPackages;
>   pathsToLink = [ "/share/icons" ];
> };
> ```
> 
> Then refer to it instead.

This also does not work, at least from what I can see. Infinite recursion error remains.
