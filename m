From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix hardware acceleration
Date: Mon, 06 Dec 2021 23:14:22 +0000
Message-ID: <108224.c987344932@nixpkgs.nixlore.dev>
In-Reply-To: <108224@nixpkgs.nixlore.dev>
References: <108224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108224#issuecomment-987344932
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasdv sure! I [continue](https://github.com/NixOS/nixpkgs/pull/137379) to encourage [the use of `systemd` units](https://github.com/NixOS/nixpkgs/pull/147305) where it makes sense to. Thanks for creating that upstream issue. Bonus points awarded 🎉

I'll assume you already looked at our manual [which doesn't do a great job explaining things](https://nixos.org/manual/nixos/stable/#sect-nixos-systemd-nixos).

How familiar are you with `systemd` units and overrides? On most `systemd` based distros you can include override files which end up being merged together with the distro provided unit. Read up on `systemctl edit` for any regular distro if you have never run across it. The documentation is good and it's a pretty simple concept for a normal distro.

When you include an upstream unit via `systemd.packages` you add this exact unit file as the "distro provided" unit. Any additional configuration added to `systemd.services.jellyfin` is **not** merged at the `nix` level, but instead added as a separate override file... like you would do on a non NixOS distro. So you take the base upstream unit and then any changes you make you can do in the NixOS module as overrides, considering any special override rules that `systemd` has. You can see this very clearly when you run `systemctl cat my.service` - this displays the upstream unit and your changes separately.

There are a few things to keep in mind. Some NixOS specific, others are just general `systemd` things to know. The biggest gotcha is to remember to add `systemd.services.foo.wantedBy` in your NixOS module because of https://github.com/NixOS/nixpkgs/issues/81138.

Did you have any specific questions, or specific examples that you need an explanation on?
