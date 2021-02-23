From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 23 Feb 2021 01:56:06 +0000
Message-ID: <113244.rc580719412@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc580345695@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc580345695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r580719412
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -56,6 +67,13 @@ in
>        '';
>      };
>  
> +    hostName = mkOption {

In response to the structure of the settings: Right now the `settings` reflects the `config.ini` directly and allows us to use the [RFC 42-style](https://github.com/NixOS/rfcs/blob/45b76f20add8d7e0e1d0bc0eed9357b067c899a6/rfcs/0042-config-option.md) approach for configuration. It can be made a bit cleaner by auto-appending "sr.ht" or building the configs, but there are exceptions and using the INI generator is pretty nice.

As to the array of services, I think the original PR was using an approach along the lines [plugins](https://search.nixos.org/options?channel=20.09&show=services.tt-rss.plugins&from=0&size=50&sort=relevance&query=plugins). I agree that it isn't the cleanest right now. I do have a section of config options for each service, but they seem to conflict or duplicate what is in `settings`.

I'd like to get some reasonable baseline merged and improve on this, not sure what that will be though yet. I want to add better documentation of the defaults, not sure exactly the best way to do that with Freeform modules, this is my first module in this style.

Updated branch pushed.
