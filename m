From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 17 Dec 2021 11:05:31 +0000
Message-ID: <126769.c996635717@nixpkgs.nixlore.dev>
In-Reply-To: <126769@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-996635717
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should put NixOS-specific stuff in `nixpkgs/lib` if it can be avoided. Tightly coupling nixpkgs/lib with NixOS would be a step in the wrong direction.

Fine by me too, I'll give you the final say in this matter.

-----

I would like to extend the scope of this PR a bit and move most of the logic of `nixosSystem` out of `flake.nix`.

`nixosSystem` is currently a wrapper around `eval-config.nix` made up of three layers:

1. add location information to the given modules using `unsafeGetAttrPos`. I think this can be moved into `eval-config.nix`, or even `lib.evalModules`, without problems; see [this current discussion](https://github.com/NixOS/nixpkgs/pull/129924#issuecomment-996543883).
2. add a module that sets `system.nixos.revisionSuffix` and `system.nixos.revision` based on the flake's metadata. This obviously stays in the flake.
3. add `vm` and `vmWithBootLoader` configurations. I think this can be moved to `eval-config.nix`, which has the upside of also deduplicating the code in `nixos/default.nix`.

Let me know how this sounds, I'll push code shortly.
