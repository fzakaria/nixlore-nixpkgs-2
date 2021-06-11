From: "dpl0a" <dpl0a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 11 Jun 2021 20:03:29 +0000
Message-ID: <102547.c859838743@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-859838743
X-GitHub-Login: dpl0a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most basic additions to configuration.nix, this should be enough for most people:
> 
> ```nix
>   # Remove sound.enable or turn it off if you had it set previously, it seems to cause conflicts with pipewire
>   #sound.enable = false;
> 
>   # rtkit is optional but recommended
>   security.rtkit.enable = true;
>   services.pipewire = {
>     enable = true;
>     alsa.enable = true;
>     alsa.support32Bit = true;
>     pulse.enable = true;
>     # If you want to use JACK applications, uncomment this
>     #jack.enable = true;
> 
>     # use the example session manager (no others are packaged yet so this is enabled by default,
>     # no need to redefine it in your config for now)
>     #media-session.enable = true;
>   };
> ```

When i add this to my configuration.nix and try rebuilding i get 
```error: The option `services.pipewire.alsa' defined in `/etc/nixos/configuration.nix' does not exist.
(use '--show-trace' to show detailed location information)
building Nix...
error: The option `services.pipewire.alsa' defined in `/etc/nixos/configuration.nix' does not exist.
(use '--show-trace' to show detailed location information)
building the system configuration...
error: The option `services.pipewire.alsa' defined in `/etc/nixos/configuration.nix' does not exist.
(use '--show-trace' to show detailed location information)```

I get similar errors also for pulse and jack, what's happening? how can i fix this?
