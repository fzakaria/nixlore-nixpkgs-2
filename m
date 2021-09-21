From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Tue, 21 Sep 2021 17:19:20 +0000
Message-ID: <111194.c924194269@nixpkgs.nixlore.dev>
In-Reply-To: <111194@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-924194269
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd propose adding a second path in a followup to #138178, that looks in /usr/lib, which is where other distros put their NSS modules.

Not necessarily, they might be in e.g. /lib/x86_64-linux-gnu.

I would say to stick to your guns and just do /run/nss-modules. Whatever solution non-NixOS users are using for /run/opengl-drivers/lib would apply here, whether that's manually creating the directory and symlinking the distro's files there, or mounting it with nix-user-chroot.
