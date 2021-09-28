From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: allow system resolvconf implementation if available
Date: Tue, 28 Sep 2021 17:47:37 +0000
Message-ID: <139530.c929486071@nixpkgs.nixlore.dev>
In-Reply-To: <139530@nixpkgs.nixlore.dev>
References: <139530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139530#issuecomment-929486071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This moves openresolv to the end of PATH, but it doesn't actually handle prioritization based on whether the user has configured their system to use systemd-resolvd.

This could be done via modules but then the issue wouldn't be solved if you use nixpkgs on eg Debian.

> Ahhh. So I'd suggest this be solved globally somehow rather than a one-off hack to wireguard-tools.

That would require a bigger refactor which should probably done be done at some point.

> On Nix, if systemd-resolvd is in use, that resolvconf should be in PATH, and if it isn't used and openresolv is used instead, then that should be in PATH. Making that happen correctly doesn't have anything to do with this package here.

It does because if you use nixpkgs on a none-NixOS machine we have no control over what is in PATH or what is not which means we can't rely on modules to solve this for all systems.

----

The only alternative I see to moving resolveconf to the end of the PATH is to remove it entirely as this should continue to work on none-NixOS systems like Debian.
