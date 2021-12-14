From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Tue, 14 Dec 2021 06:48:40 +0000
Message-ID: <150548.c993211444@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-993211444
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream config is like 2000 lines of Lua, and it's not really intended to be _modified_, it's more likely you're going to write your own scripts on top of it.

You're presumably talking about the [upstream scripts](https://gitlab.freedesktop.org/pipewire/wireplumber/-/tree/master/src/scripts)? Those are very different from the [upstream config](https://gitlab.freedesktop.org/pipewire/wireplumber/-/tree/master/src/config), which despite being some 500 lines of lua is indeed very much intended to be modified by the user. [It is not very fun to reproduce in nix](https://github.com/arcnmx/nixexprs/blob/master/modules/nixos/wireplumber.nix).

(essentially, the config lua scripts generate json(ish) configuration data to be passed to the scripts, which then actually do all the work - and lua is the only available method for providing said config data to the scripts. iow the lua configs serve as an overly complex preprocessor for the actual configuration data)
