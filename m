From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 26 Jan 2021 15:32:20 +0000
Message-ID: <100655.c767623231@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-767623231
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's maybe unclear to people, so I should say this specifically. There are two separate things that need to happen around `ld.so.cache`:

In the FHS environment made by Nix developers to provide graphics drivers for Steam/pressure-vessel, there needs to be a ld.so cache readable by `capsule-capture-libs`, listing your libraries. It can either be `/etc/ld.so.cache`, or a symbolic link `/etc/ld.so.cache -> whatever you want`, or it can be a different path that we can patch libcapsule to look at - but it will need to be a fixed path that we can compile into capsule-capture-libs, not something hash-addressed that changes every time you rebuild NixOS' glibc. If you grep the libcapsule source code for `/var/cache/ldconfig/ld.so.cache` you'll see how we handle this for Clear Linux, which is another distro that doesn't want to use `/etc/ld.so.cache`.

And then, when we import NixOS' glibc into the container set up by pressure-vessel, when your glibc reads its ld.so cache, it needs to find *our* libraries - so we make it a symlink to `/etc/ld.so.cache`. If you grep the pressure-vessel source code for `/var/cache/ldconfig/ld.so.cache` you'll see how we handle this for Clear Linux (we end up with a symlink `/var/cache/ldconfig/ld.so.cache -> /etc/ld.so.cache` inside the container, to make sure *their* glibc will load *our* cache).
