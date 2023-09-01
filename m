From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 01 Sep 2023 15:17:33 +0000
Message-ID: <237439.rc1313171617@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1312781339@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1312781339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1313171617
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
> +  # if the overlay has to be applied multiple times
> +  packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
> +in
> +self: super:
> +mapAttrs (name: file:
> +  self.callPackage file { }
> +) packageFiles

I didn't try this, but I now added a comment suggesting this for a potential future optimisation: [diff](https://github.com/NixOS/nixpkgs/compare/4d49c6b94cc40b4ae1afab8eb33c4f78ef9122cd..ebea45378c8d4bd2efdee343c3422509f64ca7b3#diff-caaafdd48fde2a02cd655ca77794b57e1f72f1edce04b239ab72f212ba9d1608)
