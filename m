From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana: provision data in YAML
Date: Sat, 17 Sep 2022 16:44:10 +0000
Message-ID: <191464.c1250103174@nixpkgs.nixlore.dev>
In-Reply-To: <191464@nixpkgs.nixlore.dev>
References: <191464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191464#issuecomment-1250103174
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we don't need to specify any options explicitly, because the names map 1:1 to the Grafana settings names

I'd still keep those since we get type checking and documentation for free.

> from what I understand, RFC42 suggests to remove the options that aren't often used

I think that this should be considered on a case-by-case basis: unless an option is completely obscure I'd say it doesn't hurt considering that we **already have them written down**. If you'd implement the grafana module just now, it'd be perfectly understandable if you would've left out most of them.

> if we can afford to switch to a services.grafana.provisioning that would take in both path and settings without breaking the API and them emitting a warning to encourage switching to services.grafana.provisioning.settings would be best

I guess I wasn't clear enough here: that is exactly what I want as well ;-)
This can probably be implemented by mapping everything from `services.grafana.provision` (i.e. the existing options) to `services.grafana.provisioning.settings` (perhaps a single `mkRenamedOptionModule` is sufficient here).
Btw I just realized that I talked about `services.grafana.provisioning` even though `services.grafana.provision` is currently used. 
Not sure if we want to put `path`/`settings` into `provision` or use `provisioning` (that would probably be kinda confusing, OTOH consistent with upstream's naming and probably easier to implement), so I'd leave that open for discussion.

> It would also be very nice to have you look at the PR I'll come up with once it's up.

Yes, of course. In the end I'm one of the maintainers of `grafana` in nixpkgs %)

As soon as this has reached a usable state, I'd probably beta-test it against my personal setup where I'm also using a few advanced features of the grafana module.
