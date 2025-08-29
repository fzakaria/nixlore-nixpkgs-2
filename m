From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Fri, 29 Aug 2025 08:28:44 +0000
Message-ID: <206467.c3236193566@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-3236193566
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to mention we had a discussion with @bendlas about adding or not `ensure*` style options to the `lldap` module as I really want to add declarative group and user creation in LLDAP and he's rightfully pushing back since it's an in progress field of research in NixOS. https://github.com/NixOS/nixpkgs/pull/425923

I think it's fine in this case because:

1. The `lldap` module relies on an upstream script to manage state declaratively.
2. The upstream script is reconciling state.

My use case for adding this is automatic setup of LDAP and SSO integration for services. I just added Authelia and LLDAP integration to my Nextcloud module (see [here](https://github.com/ibizaman/selfhostblocks/commit/ebd39bbe73d3ecc67a81d8bc3f66ed6ee33b142c#diff-b0d32721851b485e5f8f1db4f98e0cafe13c27c9f98adad3da0474e475cb2343R429) for the commit) and it's really cool. I'm testing the whole flow with playwright tests. Another in progress service is the new [immich](https://github.com/ibizaman/selfhostblocks/pull/523/files) one. Taking a step back, I'm trying to provide a "groupware" experience for services among other things, which implies handling more integrations behind the scenes.

I wanted to get some opinions on if we should add these `ensure*` options here in nixpkgs or if they should be kept downstream. Do they indeed fall into what we want the future of state management in Nix to be?
