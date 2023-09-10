From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Sun, 10 Sep 2023 12:10:35 +0000
Message-ID: <222916.c1712797476@nixpkgs.nixlore.dev>
In-Reply-To: <222916@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#issuecomment-1712797476
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal hey sorry for the large delay - i did manage to rewrite this module a while ago... but it isn't in a state that can be merged upstream

here are a few of the issues/remaining tasks:

- [ ] `mkRemovedOptionModule` needs to be added for all the options which no longer exist
- [ ] the documentation located in `prosody.md` needs to be updated
- [ ] modules that depend on this, like `jitsi-meet`, need to be updated
- [ ] the `xmppComplianceSuite` option needs to be added back and re-implemented on the new module
- [ ] remove the `disabledModules` bit
- [ ] the default configuration values i used for this module should be reviewed... though i'm pretty sure i used upstream suggestions
- [ ] release notes explaining the nature of these breaking changes needs to be added

the new module i wrote is relatively bare bones in comparison to the existing - the idea being that we don't want to mimic upstream documentation and re-implement all the options upstream documents (a la RFC42) - i think this is a good design choice, maybe others agree?

if you are interested in collaborating on this i would be happy to get this in a state where it could be merged here... though i don't think i'll have the energy and motivation to finish this myself because on my own system everything has been running fine for a while now

https://github.com/NixOS/nixpkgs/compare/master...aanderse:nixpkgs:nixos/prosody?expand=1
