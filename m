From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 12:09:36 +0000
Message-ID: <246461.c1660184819@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660184819
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set a `schema_version` to an older value, or update your configuration to match the upstream [configuration file description](https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file).

This behavior is caused by #176701. It essentially fails to consume your config, as it assumes that the YAML produced follows the latest schema, as [described in the option documentation for `schema_version`](https://search.nixos.org/options?channel=23.05&show=services.adguardhome.settings.schema_version&query=services.adguardhome.settings.schema_version).

The error likely comes from a missing `blocked_services` (under `dns`).
