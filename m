From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 16 Dec 2020 14:05:25 +0000
Message-ID: <100655.c746338921@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-746338921
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  If NixOS' glibc could be made to read a particular constant, hard-coded filename

We read `/etc/ld-nix.so.preload`, I'm pretty sure we could do something similar for .cache but I don't know much about the implications of that. cc @edolstra 

I'm pretty sure we couldn't load the regular file because Nix can also run on all of those Distros you mentioned and must not accidentally pull in the distro's libraries.

> if there was a parallel build of glibc that does read /etc/ld.so.cache, and the FHS container that @moben mentioned could be made to use that glibc instead of the normal one, then that could also be a route towards success.

That might actually be trivial to support, I'll have a go at that later.

> when I teach pressure-vessel to be able to work from within a Flatpak environment (which is a higher priority for me, because I suspect Steam-on-Flatpak has more users than Steam-on-NixOS and it's a more "normal" FHS environment), using the unofficial Steam package from Flathub could be a route to use Steam on NixOS with fewer NixOS-specific oddities.

With that working, it might even fix our FHS container because it also uses bubblewrap under the hood.
