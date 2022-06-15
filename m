From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add pkgs.pulseaudio to pipewire-pulse user unit path
Date: Wed, 15 Jun 2022 10:42:20 +0000
Message-ID: <173160.c1156309973@nixpkgs.nixlore.dev>
In-Reply-To: <173160@nixpkgs.nixlore.dev>
References: <173160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173160#issuecomment-1156309973
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's more to enable conditionally if yo go that route
> 
> I'll let @jansol comment on whether more conditionals should be added elsewhere in the module, but for this PR the systemd unit won't exist unless `services.pipewire.pulse.enable = true` since it's in a separate `pipewire.pulse` package that gets conditionally added

Exactly, so if the unit does not exist and pipewire won't provide pulseaudio functionality, then there's no point in shipping a configuration file for a service that does not exist, is there?

I'd either amend PATH unconditionally as you did initially or follow through and correctly depend on the configuration option in this module.
