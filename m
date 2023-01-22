From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 22 Jan 2023 06:03:25 +0000
Message-ID: <211172.rc1083395992@nixpkgs.nixlore.dev>
In-Reply-To: <211172.rc1083375483@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.rc1083375483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083395992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -46,67 +46,29 @@ let
> [...]
> +      minor = baseNameOf d;
> +      major = baseNameOf (dirOf d);
> +    in {
> +      name = "nix_${major}_${minor}";
> +      value = callPackage (import d) {
> +        inherit common patch-sqlite-exception boehmgc-nix_2_3;
> +      };
>      };

> We trade simplicity here to theoretical reduce the amount of future merge conflicts which is IMO not worth it.

I think it is unfair to describe the problem as "theoretical" simply because you are not affected by it.

The code above was attempting to be as general as possible; a lot of packages use this pattern (gcc, llvm, etc) and I was aiming for something that could be moved into `lib` as soon as it had a second user.  But since you prefer a shorter one-off solution I've switched to that in push 63a6de83ca1149fdc4a9d8930a311c7874315c2a.
