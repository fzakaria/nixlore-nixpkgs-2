From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Mon, 23 Oct 2023 22:30:50 +0000
Message-ID: <232490.c1776124377@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#issuecomment-1776124377
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very cool!

Worth noting that the approach is cute but a bit brittle: since the module replaces both our build system and the Kubernetes deployment, it relies on a lot of unstable implementation details which aren't part of our normal API surface.

It also relies on the nixpkgs versions of ClickHouse and goflow2 sufficiently matching the ones we ship, and while the stars currently happen to align perfectly, it is not guaranteed. For example, we make extensive use of ClickHouse features and ClickHouse frequently ships incompatible changes, new features and/or regressions.

NixOS as a standalone deployment target for NetMeta makes sense and we'd like to help, but I'm not sure whether there isn't a better way to go about it. Perhaps it would make more sense for some of this to instead be maintained in the NetMeta repo, with a separate Cue target which only (lazily) renders the parts that the Nix deployment cares about?

(CC @fionera, he and I are the maintainers of NetMeta)
