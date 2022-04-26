From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 6.1 -> 6.4
Date: Tue, 26 Apr 2022 20:45:09 +0000
Message-ID: <170479.c1110232487@nixpkgs.nixlore.dev>
In-Reply-To: <170479@nixpkgs.nixlore.dev>
References: <170479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170479#issuecomment-1110232487
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpwquality outputs were split in 4a2da4208aecd7275c59d916f96aab095178c53e and added into the python package set. I kept libpwquality in buildInputs because meson looks for it. I don't see how it's possible to get the base derivation output from python3Packages.libpwquality, so I override it the same way python3Packages does, so the build doesn't depend on the separate libpwquality for no reason.
