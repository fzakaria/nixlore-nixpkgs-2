From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: keycloak-10.0.2: 1 advisory [7.5]
Date: Sat, 20 Feb 2021 13:22:07 +0000
Message-ID: <99794.c782651009@nixpkgs.nixlore.dev>
In-Reply-To: <99794@nixpkgs.nixlore.dev>
References: <99794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99794#issuecomment-782651009
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, sorry I missed this. Keycloak has already been upgraded to `12.0.3`, so this is fixed.

Going forward, I don't think we have any other option than upgrading to the latest version at all times for Keycloak, since vulnerabilities aren't backported. People using the NixOS module in the upcoming release will also be less affected by the configuration migration issues, since the upstream configuration is always used as base and the declared settings are overlayed on top of it.

Dumping the database automatically could be investigated and would be a nice addition. However, database migrations should be performed automatically by Keycloak and critical data should always be backed up before an upgrade.

Fixed by #102955.
