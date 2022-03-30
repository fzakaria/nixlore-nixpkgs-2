From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snaps created with snapTools.makeSnap are broken if used with snapd >=2.36
Date: Wed, 30 Mar 2022 11:01:09 +0000
Message-ID: <100618.c1082986988@nixpkgs.nixlore.dev>
In-Reply-To: <100618@nixpkgs.nixlore.dev>
References: <100618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100618#issuecomment-1082986988
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a Snap limitation since 2.36 :

> Current limitations
> The following apply as of snapd 2.36:
> …
> New entries in / (root)
> Layouts cannot currently create new top-level files or directories. For example, the following layout declaration will not work:
> 
> ```
> layout:
>   /foo: # Unsupported, cannot create new top-level directories.
>      bind: $SNAP/foo
> ```

It’s possible to bind an existing top level directory like `/bin` but not `/nix`
(but this is weird, since I have actually created `/nix` on my host, already)

Sources :
- https://snapcraft.io/docs/snap-layouts
- https://forum.snapcraft.io/t/snap-layouts/7207
