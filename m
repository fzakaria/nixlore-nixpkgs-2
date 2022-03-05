From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 23:24:06 +0000
Message-ID: <162624.r901016708@nixpkgs.nixlore.dev>
In-Reply-To: <162624@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#pullrequestreview-901016708
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few more recommendations for the packaging.

For the module I have the following concerns:
- Redis is still hardcoded
- LDAP is not configurable
- Plugins are not using the same python package set as NetBox itself
- The migration should probably be its own systemd unit `netbox-migration.service`
- With multiple units it might be sensible to create a `netbox.target`
- Let's not offer a package option unless we really need to. You're overriding the package already and handling multiple overrides complicates things
- The module doesn't mention where to find documentation on the expected configuration, a link from the `extraConfig` option would be appreciated

Then, add a NixOS test to verify the service starts and is reachable. Helpful so we don't accidentally break the service in the future on upgrades.
