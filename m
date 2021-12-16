From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{github,nix-thunk}: Fix
Date: Thu, 16 Dec 2021 01:09:16 +0000
Message-ID: <150635.rc770152144@nixpkgs.nixlore.dev>
In-Reply-To: <150635.patch.eef30d9132c9@nixpkgs.nixlore.dev>
References: <150635@nixpkgs.nixlore.dev> <150635.patch.eef30d9132c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150635#discussion_r770152144
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1695,12 +1695,16 @@ self: super: {
> [...]
> +    (pkgs.fetchpatch {
> +      url = "https://github.com/obsidiansystems/nix-thunk/commit/49d27a85dd39cd9413c99958c67e596756a502b5.patch";
> +      sha256 = "1p1n0123yrbdqyfk4kx3gq6bdv65l1bxgbsg51ckcwclg54xp2p5";
> +    })
> +    (pkgs.fetchpatch {
> +      url = "https://github.com/obsidiansystems/nix-thunk/commit/512867c651977265d5d8f456b538f7a364ec8a8b.patch";
> +      sha256 = "121yg26y4g28k8xv7y1j6c3pxm17vsjn3vi62kkc8g928c47yd02";
> +    })

@Ericson2314 I guess I'm a little late to this, but in the future could you make sure to include comments when you add patches like this?

If I'm a maintainer and I happen to be browsing through this file, I'll want to know the following things:

- What does the patch do?
- Why is it needed?
- When can it be deleted?
- Since you're upstream, is there some reason you can't just fix it upstream?
