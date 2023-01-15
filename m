From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `services.tailscale.useRoutingFeatures = "server"` usually doesn't work
Date: Sun, 15 Jan 2023 16:56:50 +0000
Message-ID: <209119.c1383199742@nixpkgs.nixlore.dev>
In-Reply-To: <209119@nixpkgs.nixlore.dev>
References: <209119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209119#issuecomment-1383199742
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The use of mkDefault for the tailscale option was requested by @RaitoBezarius https://github.com/NixOS/nixpkgs/pull/201119#discussion_r1037123185 from @Enzime, but I'm not sure that this makes sense. First of all, if you want to enable "server routing features", then enabling IP forwarding is a requirement, not a default. If I set useRoutingFeatures = "server" and something else sets ip forwarding to false, that's when I'd want to see an error, rather than the issue being silently ignored. Secondly, I don't understand the original comment's claim that "it would prevent fine-grained net.ipv4.conf.$interface.forwarding = true". I don't know how the kernel handles the per-interface setting being different than the "all" setting, but it seems moot; we're talking here about defaults in the NixOS module system, not in sysctl.

It's not mandatory to set *all* interfaces as forwarding, usually, the forwarding domain on a Tailscale machine is not *all* interfaces but some subset of those interfaces, therefore, it should be possible to override the all and set it up on each interface to have a well-defined forwarding domain.

Enabling IP forwarding is a requirement, indeed, but enabling IP forwarding on *ALL* interfaces is not a requirement.

A good condition should be a assert to check if there's at least one IP forwarding domain enabled.

> So, I think the mkDefaults should be removed in the above code from tailscale.nix.

I am not certain this should be the case.

It is unfortunate another module introduces a conflicting definition, but it should be managed through priority rather than enforcing it, otherwise someone else (e.g. me for example) will open an issue with a use case where it does not work because of enforcement.

If @Enzime you have some time to submit a PR increasing the option priority, it would be great.
