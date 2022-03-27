From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean2: 2017-07-22 -> 2018-10-01, unbreak
Date: Sun, 27 Mar 2022 09:53:00 +0000
Message-ID: <164779.rc835881329@nixpkgs.nixlore.dev>
In-Reply-To: <164779.rc835880310@nixpkgs.nixlore.dev>
References: <164779@nixpkgs.nixlore.dev> <164779.rc835880310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164779#discussion_r835881329
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/lean2/default.nix b/pkgs/applications/science/logic/lean2/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +    rev    = "8072fdf9a0b31abb9d43ab894d7a858639e20ed7";
> +    sha256 = "12bscgihdgvaq5xi0hqf5r4w386zxm3nkx1n150lv5smhg8ga3gg";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "lean2-fix-compilation-error.patch";
> +      url = "https://github.com/leanprover/lean2/pull/13.patch";

Given that this has not yet been merged, I think pointing to `leanprover/lean2` instead of `collares/lean2` is misleading. I know that this is how GitHub does forks, but still. Would you be OK with `https://github.com/collares/lean2/commit/09b316ce75fd330b3b140d138bcdae2b0e909234.patch` instead?
