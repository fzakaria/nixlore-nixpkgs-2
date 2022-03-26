From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Sat, 26 Mar 2022 10:35:24 +0000
Message-ID: <165231.rc835749076@nixpkgs.nixlore.dev>
In-Reply-To: <165231.patch.435a5b675be2@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev> <165231.patch.435a5b675be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#discussion_r835749076
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -116,6 +116,16 @@ in {
>          };
>        };
>  
> +      audio = {
> +        enable = lib.mkOption {
> +          type = lib.types.bool;
> +          # this is for backwards compatibility

Generally, it looks good to me. But I am still not sure about this option (since backwards compatibility carries the connotation of old vs. new to me). What do you expect the path forward to be?

- The option will remain alongside with `{pulse,alsa,jack}.enable` forever. Then it is redundant (except for disabling this when using PulseAudio as the main soundserver and JACK-on-PW? Is that really a thing?)
- The options will remain but will need to be manually activated.
- The individual options will be removed. Then we lose granularity.
