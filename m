From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add upgradeFrom option to upgrade from an old postgresql version
Date: Mon, 05 Jul 2021 16:11:03 +0000
Message-ID: <129285.c874217837@nixpkgs.nixlore.dev>
In-Reply-To: <129285@nixpkgs.nixlore.dev>
References: <129285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129285#issuecomment-874217837
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I'm solving is that currently when I upgrade to a new version it automatically starts new postgresql and does initdb (good) and afterwords adds other users and databases, which breaks updating (bad).

Meaning this point where pg_upgrade is run is the only point in the startup where it could be run and there is no specific "upgrade mode" for postgresql that doesn't run the extra sql after initdb
