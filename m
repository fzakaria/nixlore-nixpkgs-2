From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve support for the rr debugger in nixos containers
Date: Sun, 04 Oct 2020 07:54:34 +0000
Message-ID: <99535.c703217903@nixpkgs.nixlore.dev>
In-Reply-To: <99535@nixpkgs.nixlore.dev>
References: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535#issuecomment-703217903
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mainly relates to implementing the second point:

https://github.com/gsliepen/tinc/issues/252#issue-705902018 should contain all the information I needed to get seccomp working, albeit we would want to do things cleaner;*
https://github.com/mozilla/rr/wiki/Docker has a little bit of information about what rr needs enabled. but it mostly just disables all restrictions, systemd-nspawn does not provide a way to do this** per https://lists.freedesktop.org/archives/systemd-devel/2020-June/044756.html
- [ ] it would probably be nice if there was a wiki article with more details, or at least som manner of documentation to refer to

`--system-call-filter` can be used to whitelist (more info in tinc issue) syscalls, the implementation can be found at: TODO
either:
- [ ] **figure out if a wildcard can be used to whitelist everything
  - [ ] figure out if this applies to extra values
- [ ] manually whitelist individual items
- [ ] It may be the case that only exposes a means to whitelist named syscalls; rr also has a specific extra numeric range which it uses for internal communication (TODO: xlink). Lacking this, users must use the `-n` flag with `rr record` (sufficiently new versions tell you this when you attempt to start it).

- [ ] Does rr require a set of permissions effectively equivalent to root access? At that point limiting the enabled syscalls will not be secure (but I think nixos-container doesn't have much in terms of security guarantees to begin with? does it?), but it may still be a good idea to not just whitelist everything simply for general resiliency purposes?

 *I didn't actually go through with it all the way and just used `-n`
