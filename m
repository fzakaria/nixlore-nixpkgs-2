From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Mon, 14 Jun 2021 21:00:12 +0000
Message-ID: <126319.c860991736@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#issuecomment-860991736
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my part: I'm sorry for the way I handled things too. I was attempting to consolidate discussion in a single place and avoid additional NixOS folks from piling on, but locking _all_ of the issues/PRs wasn't particularly helpful and really only served the purpose of shutting frenck out of the discussion (and people continued to pile on anyway); I should have left at least one of the issues open.

(to @frenck : thanks for your contributions to Home Assistant, and to open source software in general; you're clearly a very talented software developer and we're very grateful for all your efforts in the home automation space and elsewhere)

> > We are working on this and because of the amount of packages we won't be done for a while. Users of home-assistant on NixOS need to be aware of this and watch their logs closely.
> 
> This is part of the issue I have with the way it is distributed by this project. It gives the user the idea of running Home Assistant, however, at this point, it is known not to be a full Home Assistant and the end-user may run into surprises. In the end, they will knock on the door of Home Assistant and the integration maintainers.

I was wondering about this: it turns out at the moment I _think_ NixOS HA installs are reported as being HA Core, which is not correct since we don't meet the criteria in https://github.com/home-assistant/architecture/blob/master/adr/0016-home-assistant-core.md (we're not in a venv, we're using the distro-provided Python packages). We should figure out if we can set up HA in some way to explicitly mark it as unsupported by upstream (possibly by forcing https://github.com/home-assistant/core/blob/dev/homeassistant/helpers/system_info.py#L41 to set installation_type to "NixOS Distribution: Unsupported by Home Assistant"?)

I think @mweinelt was looking at making our documentation more explicit as well that installations through NixOS configurations are unsupported by upstream as well, and should be considered an "unofficial method" per https://github.com/home-assistant/architecture/blob/master/adr/0012-define-supported-installation-method.md, but some in-product note would be useful too.
