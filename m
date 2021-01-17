From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 17 Jan 2021 19:53:27 +0000
Message-ID: <109561.c761869640@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-761869640
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is darwin even supported by upstream?

Yes! It's [mentioned](https://github.com/matrix-org/dendrite/blob/master/docs/INSTALL.md#install-kafka-polylith-only) the installation instructions at least. FWIW it seems to work fine locally (for me). 

> By default, no kafka is used AFAIU, however it's configured in your defaults.

 I'm using [Naffka](https://github.com/NixOS/nixpkgs/blob/9fbe3acdf03f7d6e074e5f08f54816a1b5b2b162/nixos/modules/services/misc/matrix-dendrite.nix#L126). It's just configured under the kafka section. Do you mean the ports I set up?

> As shown in an example in rfc42, settings that are not expected to be used in 99% of the deployments should be set with a mkDefault.
>The RFC doesn't prohibit explicitly defined options in the settings-submodule: in some cases I'd prefer to have explicit options set, at least for e.g. network ports.
> I'm not sure if it's a good idea to just use all defaults from the upstream config, especially since it seems (to me at least) to be a reference to all possible configuration options: 
> I'm not really sure if we want to hard-code any third-party servers as trusted (as option default it may be fine though since it can be seen in the manual then).

If I delete the non-pertinent sections of the config from settings, can people still configure these options? (This is my first nixos module). 

Which upstream defaults should we keep then? And which one's should we make options? Right now I'm assuming port, and servers should be options, are there any others?

> Have you checked whether it would be sufficient to use DynamicUser in conjunction with StateDirectory from systemd rather than configuring a new user? This is not a requirement, though I'd be curious if that would suffice :)

I can try! Do you have a reference I can base this off of? One issue is I'm storing the keyfiles in the user home directory, which needs to persist (and I believe a dynamic user's home directory will be wiped). We probably don't want to store these in the nix store.
