From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tailscale: add openresolv to path
Date: Fri, 09 Apr 2021 19:48:45 +0000
Message-ID: <118742.c816929646@nixpkgs.nixlore.dev>
In-Reply-To: <118742@nixpkgs.nixlore.dev>
References: <118742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118742#issuecomment-816929646
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, on a non-nixos system, we probe for which binaries are in $PATH, combined with other stuff like dbus services and hints in /etc/resolv.conf. Part of the problem with nixos is our $PATH is mostly empty.

If there's a nice way of specifying "include (e.g.) resolvectl in tailscale's $PATH, but only if resolved is enabled systemwide", then that would make our general heuristics work correctly.
