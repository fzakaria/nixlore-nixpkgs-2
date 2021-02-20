From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Sat, 20 Feb 2021 10:06:11 +0000
Message-ID: <113716.c782599465@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-782599465
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note that I don't expect this to be merged kinda soon. This was mostly intended as an "experiment" for now. Before this hits upstream master, a few more people should review this (especially the C patch). To give this some kind of basic test coverage, I'll use this on my laptop for now to see if I encounter any issues.

I think patching `wpa_supplicant` itself is kinda extreme for this problem. Maybe you can try overriding `systemd` service's `script` attribute to combine `configFile` and `/etc/wpa_supplicant.conf` into a single file and then feed that file to `-c` argument.
