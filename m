From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merge some of flake-utils into nixpkgs
Date: Sat, 15 May 2021 15:56:59 +0000
Message-ID: <123117.rc632976234@nixpkgs.nixlore.dev>
In-Reply-To: <123117.patch.2e3ef710e718@nixpkgs.nixlore.dev>
References: <123117@nixpkgs.nixlore.dev> <123117.patch.2e3ef710e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117#discussion_r632976234
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -302,6 +302,35 @@ rec {
> [...]
> +   *
> +   * Type:
> +   *   mapAttrsJump ::
> +   *     [String] -> (String -> AttrSet) -> AttrSet<String, AttrSet>
> +   *
> +   * Example:
> +   *   mapAttrsJump ["x86_64-linux"] (system: { hello = 42; })
> +   *   => { x86_64-linux = { hello = 42; }; }

This example looks like the regular `genAttrs`. Probably should be something like `{ hello = { x86_64-linux = 42; }; }`.
