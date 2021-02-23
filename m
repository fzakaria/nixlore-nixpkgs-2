From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Tue, 23 Feb 2021 13:58:42 +0000
Message-ID: <108414.c784221519@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-784221519
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not going to suggest my changes on the diff because I think it's more helpful to address this conceptually. I'm going to start with the points that are going to influence how this code looks the most.

* Transitioning our current packaging to this

There are a few issues:
1. Every package needs a maintainer ideally
2. How the builder works is not going to be, and I don't expect it to be, enough for every package to work in nixos
3. index ID in package name to avoid collisions?

I'm going to try to explain these in detail and suggest what I think we should do.

### Number 1&2

1&2 are linked so I will answer them similarly. 
To help me explain this I'm going to go over how I see `nodePackages` working since it's kinda similar to the issue we have here, except that packaging generates nix and here we don't. 
If you already know about `nodePackages` in detail then sorry in advance since I'll probably be reexplaining things you already understand.
In `node-packages/default.nix`,  there is a detailed file of overrides, this is achievable because `buildNodePackage` works like many of the other `buildXPackage` functions in nixpkgs. 
So as a first tangible goal there's:

1. Make `buildShellExtension` flexible

We can then have overrides for some of these packages so the more complicated extensions can actually work, and have maintainer fields. I would then request that we should split out the overrides into separate files, and not one giant one.

### Number 3

There is an alternative to having the `index ID` be in the name. This would be having every package number by their UUID...  I have to say that, to a user, adding `gnomeExtensions."dash-to-dock@micxgx.gmail.com"` seems a bit more sensible than a "strange number".  So second tangible goal:

2. Name packages after UUID instead of dash separated names and index ID


For now I would say that good examples to see how this works in nixpkgs is `buildPythonPackage` and `node-env.nix` `buildNodePackage`. 

### Tangents
Another parallel that we can have with `nodePackages`  is `node-packages.json`. The process of packaging a node-package is to add the program you want to the file and regenerate using the `node2nix` tool. They don't package all of node, and they probably shouldn't and couldn't :grinning:  But here I think it's acceptable to expose all of them,  
my tab completion said "300 lines". The issue is that it could be interpreted that all `300` packages are going to work. This is difficult because you'll only know... exactly inside gnome-shell. It's not like the haskell packaging where it can be marked as broken right away and someone can file a bug. So maybe a second goal is finding a way to tell the user that "nixpkgs has all the gnome-extensions, most should work but some may be broken". Ideally with documentation and something in the nix output.

I'm going to steer away from documentation being a goal for now because we're just at a point where things might change a lot, but the other point can be implemented in nix code.

I could suggest:
* a blocklist and an allow list

`meta.broken` is exactly this. Though I have the feeling someone might disagree on this, since I believe there has been a discussion about "broken build & broken at runtime", and this has yet to be sorted out.  The alternative would be to do nothing and let people report them as broken. I'm thinking likely this will be what we have to do.


### Closing
Thank you soo much for your PR @piegamesde  :sparkles: 
I've been hoping for something like this for a while and you did it.
Lately my availability has been a bit better now, and I'm only choosing to focus on a few PRs and this is one of them. I don't want this to go unnoticed. Also, thank you @andir for the preliminary review.

:v:
