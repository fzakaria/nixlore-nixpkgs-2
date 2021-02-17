From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: default askpass programs
Date: Wed, 17 Feb 2021 09:26:39 +0000
Message-ID: <113339.c780422946@nixpkgs.nixlore.dev>
In-Reply-To: <113339@nixpkgs.nixlore.dev>
References: <113339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113339#issuecomment-780422946
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I choose one or more proper full-fledged DEs, I would expect at least one of them to take precedence and not a generic askpass.

The question of one taking more precedence is more of a perspective of how strange it's going to look if seahorse's askpass is used in plasma or vice versa. I think in that case it's better to just use the default and let the user choose which one they want to use globally. 

> don't set it globally, but instead source it as part of the session setup for each DE

I don't understand this well. the most elegant solution I thought up of was option two in https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-778693934, which is complicated for a niche condition that just achieves what program to use to ask for someone's ssh credentials. I just don't see any huge payoff to implementing per-session controls to configure this. 

> have a global toggle for preferred DE. There are other applications where each DE provides their own, so being able to globally toggle which DE has the higher priority is an alternative

I really don't understand this either. It sounds like I'd have to introduce an option `preferredDesktop`, keep this code and have it be aware of this. And maybe `preferredDesktop` is useful in other places that need to intuit if someone is using multiple desktops. Major drawback is its uses seem to be broader than this problem itself which would need a release note and probably documentation.
