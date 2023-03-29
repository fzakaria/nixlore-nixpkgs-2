From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce4-panel: 4.18.2 -> 4.19.0
Date: Wed, 29 Mar 2023 17:41:54 +0000
Message-ID: <223616.c1489034729@nixpkgs.nixlore.dev>
In-Reply-To: <223616@nixpkgs.nixlore.dev>
References: <223616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223616#issuecomment-1489034729
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems a sensible default.
However, given the relatively slow rate of releases (XFCE roadmap vs. other DE's) I would also see value in carrying the latest development release. In particular, this is beneficial both for the XFCE project (some downstream users trying development releases and reporting back bugs which then can be fixed and not to make it into the final release), and NixOS (as staging changes here wouldn't popup as stable-bumps-before-release problems).

Given this, I think it may be prudent to have a 'dev-version' attribute in relevant packages (where it would differ from 'version'). Now implementation wise, to keep the derivation churn to a minimum (can't have a 'dev-version' bump causing a rebuild of stable) this would likely require a refactor to the 'sources.nix' paradigm (used in wine and other area of nixpkgs). In addition, I would use a selector attribute 'devVersion ? false' (in the top-level XFCE file) to keep the number of top-level attributes the same (with the downside being no default exposed 'devVersion=true' attribute means no Cachix support).

Thoughts about such a refactor?

[I'm not sure who else to tag as an interested party for such a refactor (only you two are on the maintainers list ;))]
