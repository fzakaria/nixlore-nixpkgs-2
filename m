From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mjolnir.pantalaimon.options has no effect
Date: Thu, 18 Nov 2021 08:11:56 +0000
Message-ID: <146350.c972630576@nixpkgs.nixlore.dev>
In-Reply-To: <146350@nixpkgs.nixlore.dev>
References: <146350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146350#issuecomment-972630576
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I tried fixing it but I'm not really able to, probably due to a lack of knowledge in NixOS modules. The mjolnir-module was more or less my fist "real" NixOS module.

------------------------------

In the mjolnir module when [merging](https://github.com/NixOS/nixpkgs/blob/268572ad4dc463b43c0ff99156a2af219614cac0/nixos/modules/services/matrix/mjolnir.nix#L189-L192) the `{ homeserver = cfg.homeserverUrl; }` and `cfg.pantalaimon.options` there were brackets missing:

```
nix-repl> lib.mkIf true { homeserver = "https://matrix.org"; } // { listenPort = 8100; }
{ _type = "if"; condition = true; content = { ... }; listenPort = 8100; }
```
vs
```
nix-repl> lib.mkIf true ({ homeserver = "https://matrix.org"; } // { listenPort = 8100; })
{ _type = "if"; condition = true; content = { ... }; }
```

but when using the fixed version I get the following error (e.g. when trying to run the mjolnir test):

```
error: The option `services.mjolnir.pantalaimon.options.homeserver' is used but not defined.
(use '--show-trace' to show detailed location information)
```

When setting a default value for the `homeserver` [option](https://github.com/NixOS/nixpkgs/blob/268572ad4dc463b43c0ff99156a2af219614cac0/nixos/modules/services/matrix/pantalaimon-options.nix#L24) the error goes away but the `homeserver` value then cannot be changed from the default value defined in `pantalaimon-options.nix` ... but the `listenPort`, `listenAddress` and other options can be changed and appear in the generated config ...
