From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Mon, 23 Mar 2026 21:45:00 +0000
Message-ID: <216025.c4113889572@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#issuecomment-4113889572
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would also be nice to have some nixos tests dedicated to this feature. 

Thanks for the review! I do actually have some NixOS tests for all of this in m1cr0man/python-nixos-nspawn which I used to validate the latest set of commits here. I will port those into NixOS if/when the whole of RFC108 can be mainlined. This PR is meant to cover only the changes which I cannot perform outside of nixpkgs.

> I don't think it's acceptable to add so much nspawn related logic hardcoded into switch-to-configuration. I'm struggling to see the use-case we're trying to solve here, since it doesn't look like any of the `X-ActivationStrategy` stuff is used. If the containers are imperative, shouldn't there be no interaction needed with switch-to-configuration at all?

The main issue these changes solve is that imperative containers would otherwise be shut down by switch-to-configuration. Systemd-nspawn containers exist both as `/etc/systemd/nspawn/$NAME.nspawn` and `/etc/systemd/system/systemd-nspawn@$NAME.service`. This is a special relationship unique amongst systemd units to nspawn itself. If an imperative container is running when the config switch is invoked, the script will misinterpret the imperative container as having been deleted and shut it down.

Additionally, there is logic to handle the changing (and ignoring) of specific fields in the `.nspawn` file. Specifically, we need to handle changes to the Parameters which holds the path to the system init script, and X-ActivationStrategy which stores the activationStrategy. This field is added in the modules defined in my other repo, and is not part of this change. (Frankly, I would prefer if Nix ignored all X- prefixed fields for easy customisation of unit files.) Subject to the changes to either file, we will decide whether container needs to be started, stopped, restarted or reloaded. This is a feature explicitly documented in the [RFC itself](https://github.com/NixOS/rfcs/blob/master/rfcs/0108-nixos-containers.md#config-activation). 

The intention of this PR has always been to add the minimal set of changes to nixpkgs to make RFC108 operational on NixOS. I really can't see a solution to making things work correctly which does not involve special code in switch-to-configuration. I don't like it either honestly, but given that unique setup of nspawn containers I mentioned, it is a necessary evil. Maintaining this patchset over the last 2 years has been quite painful - it started off being part of switch-to-configuration.pl and I had to then perform the Rust port. I'd really like to get this merged so I can focus on the container modules themselves.
