From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 29 Jun 2023 09:05:00 +0000
Message-ID: <225513.c1612673079@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1612673079
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info! I think it's not a problem that `JLLWrappers` is changing `LD_LIBRARY_PATH`, because I can `patchelf` the `rpath` directly and that will take priority.

I think I've almost got it working thanks to the tips from @drsk0 above. It's not segfaulting anymore at least. I'm currently seeing an error about it not being able to find `dbus`, but I think that's a Qt thing. @drsk0's method involves using Nix-provided Qt libraries, but I'm hoping to get it to work with the JLL ones. It just needs a little more work hopefully when I get a minute.

The issue with `ImageView` is a whole other thing. It seems that when we try to precompile the `Gtk` package, it tries to open a display, which isn't available in the Nix build sandbox. Not sure if we can provide a display. The build actually works if you add `.override { precompile = false; }` and precompile after.
