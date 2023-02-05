From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geojson: 2.5.0 -> 3.0.0
Date: Sun, 05 Feb 2023 10:31:15 +0000
Message-ID: <214533.c1417377035@nixpkgs.nixlore.dev>
In-Reply-To: <214533@nixpkgs.nixlore.dev>
References: <214533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214533#issuecomment-1417377035
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this looks better.. somehow `nixpkgs-review` gets very confused if a GC run interferes.

* `python311Packages.labelbox` already fails on the current `master` branch.
* `aio-geojson-generic-client` expects `geojson >= 2.4.0` and was thereby broken before.
* `pyowm` even demands `geojson >= 2.3.0`.
* `home-assistant-component-tests.geo_json_events` uses `aio-geojson-generic-client` and `home-assistant-component-tests.openweathermap` uses `python311Packages.pyowm`.

Thus, there don't seem to be any new breakages.
