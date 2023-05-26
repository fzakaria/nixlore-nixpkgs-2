From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 26 May 2023 08:27:41 +0000
Message-ID: <222354.c1564007637@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1564007637
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mholt

So the main reason we'd prefer to avoid explicit user intervention to get this to work is that we want people to have a good out of the box experience and it's hard for users who aren't Nix experts to tell when you'll run into this problem or what's causing it when you do. For instance, we package frontend web applications that it's perfectly natural to specify directly as a web root in our structured configuration interface: those will end up served out of `/nix/store` and if you don't know that you have to explicitly change things to handle this properly you'll end up with bad caching behaviour (whether that's things being cached incorrectly or getting no caching at all). It's come up in practice in the past and tracking down the source of it was why we started carrying a patch for to fix it for nginx users. `caddy file-server --help` does say it's production ready and if we can keep that true for NixOS users we'd like to be able to!

That said, personally I would be OK with sacrificing the command-line case and only handling it when Caddy is being configured with our structured interface (by injecting the handler into our generated configuration), which is how most people will be using Caddy on NixOS. But for various boring complex reasons this would be difficult for us to do in a way that handles cross-compilation scenarios, especially when people are adding on additional Caddy modules.

For that reason I strongly prefer solutions that will let us maintain a local patch to have the correct behaviour in all cases, or have upstream Caddy handle it properly out of the box. Getting this done elegantly is the problem :)

> Actually instead of adding nix specific logics, we can simply append the inode number to the etag, it works for nix in most cases. It is done as such in actix-files: https://github.com/actix/actix-web/blob/17218dc6c88848938cebc560deafbf1c2184fa56/actix-files/src/named.rs#L379, which is used by miniserve.

So, this... is interesting? I think that if we're going to have to have Nix-local modules or patches or whatever then there's no real point to doing this over the current approach. But if upstream Caddy can strip off the Last-Modified header when appropriate (which it's [not clear will happen](https://github.com/caddyserver/caddy/pull/5556#discussion_r1205875109), and the rest of this comment is conditional on that, since otherwise we need to do something ourselves regardless), and would be willing to incorporate inode numbers in their ETag calculation, then this seems like it might work fine. For Nix store files this would mean we're effectively keying on (size, inode).

Here's a couple caveats and downsides I can think of:

* ext4 recycles inode numbers eagerly. It's not impossible that they could be reused between two versions of the same URL with the same size. It doesn't seem too likely, though: even in an "ideal" situation where you have the Nix store on its own ext4 filesystem, single-file webroot A, build single-file webroot B, garbage collect, then build single-file webroot C, it still seems like the writing of `.drv` files and so on would likely perturb things enough to prevent a collision.

* This might interact weirdly with load balancing or other multiple-machine setups: two servers serving the exact same file are likely to give different `ETag`s due to differing inode numbers. This could impair caching and I can imagine this being a blocker for Caddy doing this upstream. (The converse - a collision between two identical inodes with different content for the same URL across multiple servers - seems unlikely in any realistic setup.)

I think taking all this into account my preference list from most to least preferred goes something like:

1. If upstream Caddy is willing to drop the Last-Modified header for mtime=1 and incorporate inodes into ETags, and there aren't any huge limitations or downsides to this approach that I've missed, then just ship as-is and don't do anything special and hopefully everything just works fine.

2. Maintain a small patch to Caddy ourselves that either injects a module to fix ETag/Last-Modified headers on Nix store files, or handles that directly in `staticfiles.go`. (I'm fairly agnostic as to which unless the former ends up having some bad performance penalty we've missed; they both have their upsides and downsides in terms of complexity, "grossness", and maintenance costs.)

3. Inject our module only for users of `services.caddy` by postprocessing the configuration. Solve the cross-compilation issues with this... somehow. Hope nobody uses `caddy file-server` directly.

4. Do nothing, things just suck if you end up serving content out of the Nix store and you maybe never figure out why.
