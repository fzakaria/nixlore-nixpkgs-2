From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Mon, 24 Oct 2022 14:00:28 +0000
Message-ID: <197424.rc1003351917@nixpkgs.nixlore.dev>
In-Reply-To: <197424.rc1003186991@nixpkgs.nixlore.dev>
References: <197424@nixpkgs.nixlore.dev> <197424.rc1003186991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424#discussion_r1003351917
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -26,6 +26,7 @@
>                  system.nixos.versionSuffix =
>                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
>                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> +                nix.registry.nixos.flake = "${self}";

> * so that we can do `nix shell /etc/nixpkgs#foo`

That's fine and all, but not quite as convenient as a `nixos#foo`. I am admittedly bias on this point though, as I was also in favour of nixos/nix#4438. It would be nice to have a solution for the underlying "local ref in flake.lock breaking everything" from Nix itself though. Not sure what we could do there, maybe a fallback remote uri?

> * This line defeats lazy trees by unpacking the archive.

True, I realized that. I guess this should only be active for interactive installations of NixOS, since in that case, I can't really see a time when a user _wouldn't_ want a local reference to nixpkgs to avoid superflous fetching, and building. 

Although I'm not sure there is a nice way to detect that automatically unfortunately. Maybe we need a whole new module for sane interactive defaults. We could also add `nix.nixPath = [ "nixpkgs=${pkgs.path}" ]` to such a modue as well, for example.

Even so, NixOS has always had a local copy of nixpkgs (i.e. channels) in the past, and it seems like a generally good idea, especially with the eval cache available. For example, `nix search nixos` from a pinned nixpkgs is typically _a lot_ faster after the first invocation, and is just an all around better experience.

> * It does not seem to preserve flake metadata such as `sourceInfo`.

I took the recommended workaround mentioned in the lazy-tree's PR, which advises against just `flake = self`.

> * Closure size: this is only relevant for systems that need to be capable of evaluating. Many deployment tools do not require this feature. This includes `nixos-rebuild` with `--target-host`.

see my response to the first point

> * By depending on the Nixpkgs revision, we'll be creating more system generations where nothing changes except the Nixpkgs revision. This could lead to huge boot menus and unnecessary remote activations.

Is this really a risk in practice? nixpkgs changes so often, I've never really ran into a situation where I bumped my pin and nothing changed, but I suppose it's feasible on very minimal systems.
