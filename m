From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 22:07:24 +0000
Message-ID: <254647.rc1323647879@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323585096@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323585096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323647879
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
> [...]
> +                dns-search = "";
> +                method = "auto";
> +              };
> +            };
> +          };
> +          description = lib.mdDoc ''
> +            declaratively define NetworkManager profiles.
> +          '';

> Can you maybe give a link to some documentation that describes valid fields here?

I think I'll just add a link to redhats docs if that is fine? 
https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/configuring_and_managing_networking/assembly_networkmanager-connection-profiles-in-keyfile-format_configuring-and-managing-networking
Other then that you can use your current profiles that are most likely in `/etc/NetworkManager/system-connections` and you can use github.com/janik-haag/nm2nix to convert those to the needed nix code. 

> Question: What happens when the user changes a profile manually after it got created with ensureProfiles? 

At first nothing (only applies for edits with editors like vim tools like nmtui follow later) because network-manager needs a reload with `nmcli connection reload` to scan them and yes then they would work but only as long as `NetworkManager-ensure-profiles` doesn't run again because it [just overrides files](https://github.com/NixOS/nixpkgs/pull/254647/files#diff-0a708e7b053cf5df7620b5262936553af2242d2ce9dabde5bbeba221ece0a021R552). The unit will run at every boot and on activation so a nixos-rebuild will also trigger it. 

To be clear if a user manually adds a profile with tools like nm-applet or the gnome one they will be stored in `/etc/NetworkManager/system-connections` and won't be touched by this tool so it is possible to use this in combination with imperative/adhoc managment and at least nm-applet just displays all profiles even when there are name collisions (I didn't test this with the gnome gui or any other). 

> If its readonly do networkmanager clients have an acceptable UI for that?

More or less, if a readonly file in temp gets edited with nmtui or nm-applet they just make the file writable and move it to the persistent directory which shouldn't bother us too much.
