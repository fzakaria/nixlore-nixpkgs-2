From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 20:32:08 +0000
Message-ID: <107798.r559282215@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#pullrequestreview-559282215
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> consul: rewrite nixos module

This commit message will need some significant expansion:

I know multiple production setups where Consul is a critical infrastructure part that will go down if something in the Consul NixOS module breaks (including my own), so it would be great if every significant change to the module could be clearly outlined in the commit message.

I will try to point at some of them in the in-code comments with `Significant enough for changelog entry`.

The user-visible changes also need to go into a NixOS release notes entry (the equivalent of `nixos/doc/manual/release-notes/rl-2103.xml`).

I am also wondering if it makes sense to keep the old module for 1 release, _in addition_ to the new module proposed here (e.g. keep the old one as `services.consul_deprecated` or so), so that people who use this in production servers have an easier migration path. I don't know if there is something similar in nixpkgs for service modules yet, I'm just quite sure that this will be a risky upgrade for my org at least. (So I'm not requesting this as a change here yet but would like to know what the PR author and other nixpkgs/consul users think.)
