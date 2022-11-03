From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2211: document nsncd option
Date: Thu, 03 Nov 2022 02:02:27 +0000
Message-ID: <197986.c1301562324@nixpkgs.nixlore.dev>
In-Reply-To: <197986@nixpkgs.nixlore.dev>
References: <197986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197986#issuecomment-1301562324
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it took so long to get to this.

How's this? I left 2 notes next to your original text, added a link to that caching issue, and added a new bullet.

- `nscd` functionality, necessary to provide non-glibc-builtin NSS modules (such as `nss_systemd` or `nss_ldap`) can now be provided by `nsncd`, by setting `services.nscd.enableNsncd` to `true`.

  - The `nscd` daemon provided by glibc isn't very reliable (**editor's note**: why? link to issue?), and [it's not fully
  possible to disable caching functionality](https://github.com/NixOS/nixpkgs/issues/135888), causing various issues (**en**: like what?) and failed lookups.
  - In contrast to `nscd`'s behavior of caching module responses on its own, `nsncd` merely forwards requests to NSS modules, letting them handle caching as desired.

  - We plan to use `nsncd` by default in NixOS 23.05.
