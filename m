From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 13:29:28 +0000
Message-ID: <246461.c1660327152@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660327152
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the idea would be to issue e.g. a warning if `services.adguardhome.settings.schema_version != pkgs.adguardhome.passthru.schema_version`?

I could see that this would work, yes. I think `nextcloud` handles this similarly, but nextcloud could have problems with a missing step in the upgrade path. For adguard home, one `schema_version` could work just fine for all eternity, as the schema gets updated either way on start. That's why the adguardhome test gets away with `schema_version = 0`.
