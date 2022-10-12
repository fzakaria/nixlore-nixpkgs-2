From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrbk: settings option (in NixOS module) mishandles non-volume sections
Date: Wed, 12 Oct 2022 12:51:13 +0000
Message-ID: <195660.c1276124560@nixpkgs.nixlore.dev>
In-Reply-To: <195660@nixpkgs.nixlore.dev>
References: <195660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195660#issuecomment-1276124560
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [servcies.btrbk.instances.<name>.settings](https://nixos.org/manual/nixos/unstable/options.html#opt-services.btrbk.instances._name_.settings) is a nested attribute set, implying that the configuration should be order independent and hierarchical (like JSON).

`instances.<name>.settings` are always generated under a `volume <name>` section. So any settings inside will actually belong to that volume, according to btrbk's "applying to last volume" behavior.
This makes the setting generation is truely order independent, and prevent the footgun of btrbk's handling of configurations.
The current impl should prevent but not cause the cross-interaction.

Is there any *practical bug* you have met with the current config generation?

> like extraConfigs elsewhere would be most appropriate.

No. In module system, options are merged by some implicit order when there is no explicit `mkBefore` or `mkAfter`. This makes `extraConfig` approach have a surprising interaction with other definitions of the same option, contradicting your intention.
