From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 13:57:13 +0000
Message-ID: <246461.c1660389077@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660389077
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding YAML vs JSON: JSON is a strict subset of YAML, so all JSON is valid YAML. That's why `toJSON` is often used to generate the configs for YAML-consuming tools.


The changing `schema_version` is a side-effect of [this `checkPhase`](https://github.com/NixOS/nixpkgs/blob/59207cc93015ba7a5b0436bb669587cb81177326/nixos/modules/services/networking/adguardhome.nix#L18), which apparently performs the schema migration while checking (this feels wrong, now that I think about it).

This might also explain why you're seeing JSON for `schema_version = 24;` but YAML for everything else. It's likely that the JSON gets rewritten as YAML by the checkPhase.


Regarding your problem: You could try to set `schema_version` to an even older version. I was just assuming that `20` should work here, as it was the version before the current one (so I'm a bit surprised that this does not change anything).

Also note that `mutableSettings` belongs to the same level as `settings`, not inside it (so it does not end up in the YAML).
