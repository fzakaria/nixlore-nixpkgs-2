From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sat, 04 Jul 2020 01:05:25 +0000
Message-ID: <92106.rc449725810@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449707492@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449707492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449725810
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -66,21 +67,15 @@ in
> [...]
>          description = ''
>            The permissions to set for download-dir and incomplete-dir.
> -          They will be applied on every service start.
> +          If not null, they will be applied on every service start.
>          '';
>        };
>  
> -      port = mkOption {

@Ma27 You're right, and even more so since the RFC0042 states that "removing options has always been nigh impossible", but what should we do with this old ˋportˋ? Having both ˋportˋ (passed with ˋ--portˋ or with ˋconfig.services.transmission.settings.rpc-port = cfg.portˋ) and ˋrpc-portˋ (passed with ˋsettingsˋ) becomes a problem when considering which option should be used in a firewall config, because both can still be set to different values, even with ˋconfig.services.transmission.settings.rpc-port = cfg.portˋ. I could render it innocuous by adding an assertion ˋcfg.port == cfg.settings.rpc-portˋ but I would have to add a ˋ|| cfg.port == null || cfg.settings.rpc-port == nullˋ to handle the case where only one is defined, and then the firewall would have to deal with the null case... Adding all that complexity only to support a confusion that could simply be removed, feels wrong to me. ˋrpc-portˋ is not removable and is type-checkable with an assertion, so I think that removing ˋportˋ is the least confusing choice for the users interface and the less noisy one for the developers, unfortunately at the cost of backward-compatibility. This said, if you have a better idea, you're welcome :)
