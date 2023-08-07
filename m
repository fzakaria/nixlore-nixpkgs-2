From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Mon, 07 Aug 2023 11:14:10 +0000
Message-ID: <246461.c1667663556@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1667663556
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think that I understand the problem now. @dmoonfire you're likely correct. To reiterate the problem, and let's assume without loss of generality that the old schema version is `20` and the new one `24`:

 1. Config file in `/var/lib` is on version `20`
 2. AGH gets updated in nixpkgs to schema version `24`
 3. nix-controlled portion of the config file gets recreated by the module
 4. `checkPhase` running the AGH with `24` bumps the schema version and layout in the nix-controlled portion
 5. The generated and the residing configs get merged, where the generated one takes precedence

So the old config is on a schema version pre 24, while the one that gets merged is at 24.

I'd assume one fix would be to bump the residing schema version prior to merging, and another one would be to not merge if residing version < generated version.
I'm preferring the first approach, as the second one does the same, but requires one additional restart. Thanks to the statefulness of it, it is likely sufficient to just add
```sh
${pkgs.adguardhome}/bin/adguardhome -c "/var/lib/AdGuardHome/AdGuardHome.yaml" --check-config
```
into the `preStart` **prior** to merging, which should bump the residing config to the "new" schema version.

Any objections?
