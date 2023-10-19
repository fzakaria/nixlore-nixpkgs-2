From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Thu, 19 Oct 2023 12:13:22 +0000
Message-ID: <257100.rc1365411891@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1352075369@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1352075369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1365411891
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,31 @@
> [...]
> +      libVersionInfoOverlay = finalLib: prevLib: {
> +        trivial = prevLib.trivial // {
> +          versionSuffix =
> +            ".${finalLib.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
> +          version = finalLib.trivial.release + finalLib.trivial.versionSuffix;
> +          revisionWithDefault = default: self.rev or default;
> +        };
> +      };

> I'm not sure if we want to have a flake-input for nixpkgs

I don't see a problem with that; only an inconvenience, which is lock file pollution, which is solvable and should be solved on the Nix side.
- https://github.com/NixOS/nix/issues/7730

Oh and subflakes are still broken. That's an actual problem. Never mind.



> * move the lib overlay somehow into lib itself.

We could have a separate "internal" file in `lib/` that takes care of implementing the version setting, without polluting the `lib` attrset. Both flakes could use that file.



> * Also, wouldn't that give wrong (or misleading) results when evaluating e.g. `self.shortRev` from `lib/flake.nix`?

The whole business about versions is error prone if your expectations of it are too high. Not sure how to manage those expectations.
