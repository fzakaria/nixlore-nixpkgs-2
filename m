From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Thu, 14 Sep 2023 10:11:26 +0000
Message-ID: <255009.rc1325725290@nixpkgs.nixlore.dev>
In-Reply-To: <255009.rc1325674299@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.rc1325674299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325725290
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn-hash.nix b/pkgs/servers/mastodon/yarn-hash.nix
> @@ -0,0 +1 @@
> +"sha256-e3rl/WuKXaUdeDEYvo1sSubuIwtBjkbguCYdAijwXOA="

When I run the update script _within_ nixpkgs via `nix-shell ./maintainers/scripts/update.nix --argstr package mastodon` I also see this behavior 👍🏼 I'll update the `yarn-hash.nix` file accordingly.

What I can't figure out, and I'd been chalking up to my being very new to nix, is why [this usage](https://gitlab.com/tootcat/nixos-config/-/blob/79890506fb038a7727d6b9e4e2538314ab096411/update.sh#L29) seems to be running the update script from a different rev of nixpkgs (without the `yarn-hash.nix` generation) even though the [flake specifies this branch](https://gitlab.com/tootcat/nixos-config/-/blob/79890506fb038a7727d6b9e4e2538314ab096411/flake.nix#L5). What do you think?
