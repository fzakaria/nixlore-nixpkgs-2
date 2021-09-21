From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Tue, 21 Sep 2021 13:58:52 +0000
Message-ID: <111194.c924017277@nixpkgs.nixlore.dev>
In-Reply-To: <111194@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-924017277
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/138178 re-rolls parts of this, by loading nss modules from `/run/nss-modules`. I didn't add the complicated "multiple paths, separated by colons, read from an environment variable".

We can probably get along with a static set of paths to look in.

>  In particular it's intended for non-NixOS, non-nscd environments that require non-standard NSS modules.

I'd propose adding a second path in a followup to https://github.com/NixOS/nixpkgs/pull/138178, that looks in `/usr/lib`, which is where other distros put their NSS modules.

I don't think we should use `/nix/run` or anything like that on non-NixOS, as NSS modules are provided by the distribution, and already installed in `/usr/lib`.

Using that approach, nix-built binaries running on non-NixOS, without nscd installed will just use whatever NSS modules are configured by the other distro itself, without the need to also manually install them through Nix.
