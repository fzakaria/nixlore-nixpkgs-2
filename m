From: "J-Swift" <J-Swift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Sun, 29 Oct 2023 20:37:27 +0000
Message-ID: <242359.c1784218759@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1784218759
X-GitHub-Login: J-Swift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PJungkamp hey, thanks for documenting everything here and in that linked issue. ~I tried to use your fork, and it compiles successfully but I'm still getting the `Device creation failed` error. Anything else you might have set on your nixos config to get this all working (specifically with Jellyfin)?~ EDIT: Sigh....  for anyone else... make sure you aren't running via `sudo`.... it succeeds when running as my regular user. Very odd

EDIT2: it looks likes its because I was setting the various envvars using `environment.variables` instead of `environment.sessionVariables`. That meant they were not visible to `root` as well as the `jellyfin` user.

EDIT3: last edit, I promise... you need to _also_ be sure to add these variables to `systemd.services.jellyfin.environment` so that the systemd process sees them. I'm now successfully hardware transcoding using QSV, with VPP tone mapping and low power enabled. I can even add burned in subs and 7.1 audio downgrade at the same time. Thanks again for the efforts!
