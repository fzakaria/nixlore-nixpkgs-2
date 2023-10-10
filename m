From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 10 Oct 2023 12:28:11 +0000
Message-ID: <257100.rc1352362238@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1352075369@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1352075369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1352362238
X-GitHub-Login: Ma27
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

Hmm... I'm not sure if we want to have a flake-input for nixpkgs (which would be necessary when moving the code to lib's flake.nix).

Other options I see:
* just duplicate it and add a warning on top that the code needs to be kept in sync with lib's flake
* move the lib overlay somehow into lib itself. Doesn't seem too nice to me: until now flakes are an entry-point only to nixpkgs and lib, with that change we'd assume flakes in lib itself which seems wrong to be since lib should be usable in any Nix evaluation, right? Also, wouldn't that give wrong (or misleading) results when evaluating e.g. `self.shortRev` from `lib/flake.nix`?
