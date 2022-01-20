From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Thu, 20 Jan 2022 23:43:46 +0000
Message-ID: <126769.rc789234772@nixpkgs.nixlore.dev>
In-Reply-To: <126769.patch.5ab62e17b510@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev> <126769.patch.5ab62e17b510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#discussion_r789234772
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -21,35 +21,13 @@
> [...]
> -                {
> -                  system.nixos.versionSuffix =
> -                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
> -                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> -                }
> -              ];
> +        nixosSystem = args:
> +          import ./nixos/lib/eval-config.nix ({ lib = final; } // args // {

This line isn't uncontroversial.

I'm having trouble weighing the utility of "more stuff available" against the subjective "good architecture". That's because I can't assume that we continue to have two different `lib`s prominently available in one repo.
I like "good architecture" too, but I think the die has been cast the moment `nixosSystem` was added to `lib`.
With that consideration, the solution is to add it to `nixpkgs/lib`, along with the experimental `nixos` attr above, and turn the whole thing into a nicely consistent user experience where `lib` is just `lib`.
So unless we have a real reason to keep the split, I think this change is vaguely in the right direction, but not complete or does not go to the root of the problem.

Hence, my question is, do we envisage a practical reason to keep `nixpkgs/lib` decoupled? This would be some feasible future action where the decoupling is actually necessary.
The only action I can think of is extracting `lib` into a separate repo. Although I question the utility of this, as pkgs, lib and nixos benefit a lot from being monorepos, I can see a solution for this, which is to extract the non-coupled parts - most of lib. Only a small layer that adds nixos and perhaps pkgs attrs would have to be separated out before extracting lib into a separate repo. We can even do this preemptively by making pkgs and nixos import a wrapper in a separate file, similar to what the flake does, but not just for the flake. Equivalently, we can move the non-coupled attrs into a separate overlay in lib, so that those parts can be accessed independently.
