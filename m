From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [gnome-3.38] libhandy fixes
Date: Sat, 03 Oct 2020 19:07:32 +0000
Message-ID: <99498.r501567679@nixpkgs.nixlore.dev>
In-Reply-To: <99498@nixpkgs.nixlore.dev>
References: <99498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99498#pullrequestreview-501567679
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For seahorse I see in the dynamic header
```
 0x0000000000000001 (NEEDED)             Shared library: [libhandy-0.0.so.0]
```

And looking at https://gitlab.gnome.org/GNOME/seahorse/-/blob/3.37.2/meson.build#L40 I don't see a requirement for `libhandy-1` or a PR anywhere.
So what I believe is happening is `gobject-introspection` is needed for the subproject.
The actual error is from the subproject as well
```
subprojects/libhandy/src/meson.build:234:3: ERROR: Dependency "gobject-introspection-1.0" not found, tried pkgconfig
```
Could you drop that particular commit?

Also, I don't think we should do `treewide` for the commit (there's only 8 files changed, not 100+). If you could individually commit them that would be better :+1:
