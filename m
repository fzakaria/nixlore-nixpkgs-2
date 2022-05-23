From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Mon, 23 May 2022 15:36:48 +0000
Message-ID: <120352.c1134829404@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-1134829404
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up, we're getting close to release the v18_beta.  That fixes the gio problem you've encountered.

But beware, that release does a massive overhaul on the `openvpn3-service-logger` service.  We discovered that Ubuntu 20+ and Debian 10+ needed a D-Bus policy tweak (it'll be in the git tree and tarball) to work as expected.  The D-Bus policy files also moves from `/etc/dbus-1/system.d` to `/usr/share/dbus-1/system.d` (which is the recommended destination for policies shipped by projects).

Once our internal QA gives the green light, I'll push out the updated git tree.
