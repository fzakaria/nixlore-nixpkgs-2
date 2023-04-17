From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Mon, 17 Apr 2023 19:29:26 +0000
Message-ID: <129425.c1511966057@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-1511966057
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do provide pip right here:

https://github.com/NixOS/nixpkgs/blob/6eceb07c28016ec50dd683fda94995702b67e855/pkgs/servers/home-assistant/default.nix#L405

Home Assistant uses `Popen` to call `python -m pip install --quiet $package` in `homeassistant/utli/package.py` in function `install_package`.

Would need investigation. But with all that said:

Not sure how this could work, given that the PYTHONPATH isn't writable, and even if it were, python packages with native code can never work unpatched on NixOS.

This affects packages like numpy or zeroconf, any likely many others.
