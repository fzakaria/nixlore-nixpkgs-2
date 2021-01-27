From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 16:04:37 +0000
Message-ID: <100655.c768389744@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768389744
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For prototyping, we can just use the standard `/etc/ld.so.cache` as I did in my glibc monkeypatch

> we're mounting /nix read-only, so we can't edit its contents (in principle we could mount a tmpfs on /nix/<NAR hash>glibc/etc and copy everything except ld.so.cache into it, but that would be a lot of work to support one operating system, which is not sustainable given the number of OSs that pressure-vessel has to support)

This is what I'm doing in my new attempt, except this is done in the outer bwrap, and instead of writing ld.so.cache there, I symlink it to /etc/ld.so.cache (and generate a cache with relevant system libraries there). It should still be a symlink when pressure-vessel bind-mounts /nix, so whatever the pressure-vessel container puts at /etc/ld.so.cache should be read by it.

This prevents needing to change either our glibc or pressure-vessel, but it is kind of a hack
