From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.1 -> 21.0.3
Date: Thu, 06 May 2021 18:24:07 +0000
Message-ID: <120325.c833756144@nixpkgs.nixlore.dev>
In-Reply-To: <120325@nixpkgs.nixlore.dev>
References: <120325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120325#issuecomment-833756144
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I can confirm that https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-833736668 applies here as well.

So when using a single Nixpkgs revision for the whole system this will work as expected but at least `hardware.opengl.package` no longer works for testing Mesa updates and I guess this will have additional implications (like not being able to use a Sway built against an older Nixpkgs revision via another channel, Nix Flakes, etc.).

Problems like this where already caused by glibc updates (https://github.com/NixOS/nixpkgs/issues/95808) and it seems like we can now add Mesa to that list (which would be bad as we update Mesa much more often). Unfortunately I don't know what caused this regression, if it's avoidable, and if it only affects wlroots-based Wayland compositors or also other Wayland compositors and X11.

Not sure what to do about this PR. Should we merge it or not and do we even have a choice?

@GrahamcOfBorg eval
@GrahamcOfBorg test sway
