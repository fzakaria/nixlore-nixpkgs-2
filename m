From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Fri, 04 Mar 2022 17:35:05 +0000
Message-ID: <155655.c1059375099@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1059375099
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where do these files go today? Say they are just in an output of libc, and programs reference that output. What goes wrong?

I'm not sure I understand the question. Without nscd, glibc lookup nss modules defined in `/etc/nsswitch.conf` by loading `libnss_*.so` files, from `${glibc.out}/lib/`and everything else in `LD_LIBRARY_PATH`.

This is all fine for glibc-provided NSS modules, but doesn't allow discovery of NSS modules provided by other packages (like the systemd ones, which are quite critical for dynamic user support, or the avahi or ldap ones, …).
That's usually highly dependent on the system that's running a binary, needs to be admin-configurable. And to tell glibc where to find these nss modules, we probably don't want to set  `LD_LIBRARY_PATH` globally ;-)

Right now we do this by piggy-backing on `nscd` (without the caching part), and set `LD_LIBRARY_PATH` for only that process to the list of nss modules. glibc has some code to always ask nscd first, NixOS has nscd running, and nscd knows about all the system-wide nss modules.

This PR proposes adding another path to the glibc lookup path, before asking nscd (`/run/nss-modules-${word_size}-${glibc_version}`). Idea is that NixOS systems can provide a NSS module closure at that location (and not need nscd anymore).

@edolstra you mentioned this is worse on non-NixOS systems. However, non-NixOS systems already need nscd running so they can do lookups with non-glibc NSS modules. *This has been a problem all the time* (we just ignored it so far) and doesn't change with this PR - it just puts nscd (theoretically) out of the critical path in NixOS systems.

We could probably do a compromise - use the logic from the patch here, look in `/run/nss-modules-${word_size}-${glibc_version}`, but allowing to override this path with a `NIX_IMPURE_RUNTIME_DIR` env var (name suggested in https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-941168072).

With this approach:

 - For NixOS systems: We can move nscd out of the critical path
 - For non-NixOS: people who really want to ship a closure of NSS modules to non-NixOS systems (even though I'd argue it depends highly on the target system) could just `makeWrapper` their binary and set `NIX_IMPURE_RUNTIME_DIR` to a nix-provided path
 - For non-NixOS: people who really want to use the system-provided one (and are certain they're binary-compatible) can set `NIX_IMPURE_RUNTIME_DIR` to `/usr/lib`
 - For non-NixOS: people who don't want to control NSS modules can rely on nscd running on the non-NixOS system (like before)
