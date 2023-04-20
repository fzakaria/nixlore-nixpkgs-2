From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: munin should not pull in Ruby, Python and Java unconditionally
Date: Thu, 20 Apr 2023 23:48:45 +0000
Message-ID: <227366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227366
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[munin](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/monitoring/munin/default.nix) currently depends hard on Perl, Python, Ruby -- and Java. This adds quite a lot of bloat to a system, even though only Perl is a hard requirement.

Looking to other distros (example: [Arch](https://github.com/archlinux/svntogit-community/blob/packages/munin/trunk/PKGBUILD)), only Perl is required.

Suggestion:
- make python, ruby and java configurable [the latter should probably default to `false`]
- provide a munin-minimal package that has all three disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227366
