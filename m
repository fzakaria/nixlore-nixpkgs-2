From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flamenco, flamenco: init at 3.5
Date: Tue, 23 Apr 2024 08:57:30 +0000
Message-ID: <260812.c2071776288@nixpkgs.nixlore.dev>
In-Reply-To: <260812@nixpkgs.nixlore.dev>
References: <260812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260812#issuecomment-2071776288
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> damn..I just stumbled over your PR. I spent some time yesterday implementing flamenco (see https://github.com/gador/nixpkgs/tree/init-flamenco). I had to patch the internal storage engine though ([gador@21bde2b](https://github.com/gador/nixpkgs/commit/21bde2b47cbb7613d49589c7293745fa8d5ca124)) , because flamenco-manager always tried to store its file right next to the executable.. Did you try rendering with your pr?

I was actually thinking about patching the directory search reeeaaalll hard, but I decided against it because I didn't want the configuration behaviour to be different for the package. Instead I added `../../../../` to the nixos modules config, which corresponds to the package's path in the nix store. _This is pretty hacky and I'm open to any suggestions._

I did make this render on my homelab! Here's the [configuration I'm using](https://github.com/the-furry-hubofeverything/hubble-systems/blob/main/hosts/common/flamenco.nix), which includes network share setup and some secrets handling, so modifications are definitely required if you want to copy it.
