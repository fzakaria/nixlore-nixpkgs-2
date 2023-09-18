From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Mon, 18 Sep 2023 19:20:54 +0000
Message-ID: <253876.c1724232661@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1724232661
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Considering that @delroth never committed to said module, that was presumably not the issue there.
> 
> I disagree with the metric: taking care of sudo means that you'd also need to touch the module _if_ necessary.

Sure.  I was only pointing out that active maintainership of the module was (to my understanding) not the problem delroth had, given that:
1. they never chose to contribute to the module, despite it's poor condition;
2. the only concrete points (that I understood, at least) were about the coupling of NixOS testcases, which they do maintain.

I'm honestly not super interested in debating what they meant further, esp. as they seem not to want to provide clarification.

> > The current situation is that there is no documented maintainer for the sudo module (as opposed to the drv you maintain)
> 
> Yeah, but the `meta.maintainers` is not really enforced on NixOS modules. RIght now maintaining a package implies in most of hte cases that said person also looks after the NixOS module.

I don't understand why you bring this up, given that this isn't one of those cases?

> I still think it'd be preferable to create a `security.sudo-rs` (or whatever namespace) which does all the `sudo-rs` specific stuff. As soon as it's an actual drop-in replacement, we can still merge the two together.

I disagree, given that:
- this will (presumably) cause a breaking change for users later on;
- the actual diff needed to support `sudo-rs` in the module is really tiny (everything else is refactorings and a couple new options to control behavior that was previously hardcoded)
```
❯ git diff --stat 914bf583..e505e5cd -- nixos/modules/security/sudo.nix
 nixos/modules/security/sudo.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)
``` 


> I'm sure it wasn't meant that way by you, but especially the `Nobody is asking you to maintain sudo-rs?` seems pretty dismissive.

As you said, it was entirely unintentional and I'm sorry it read that way to delroth and you, but bear in mind that your reading of the situation is not universal either.

I really do not believe this is the right place to have those conversations however (be it you or @Nyabinary) and I won't engage further on that topic.
