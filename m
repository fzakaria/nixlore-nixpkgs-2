From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] as-tree: init at 0.12.0
Date: Sat, 01 Aug 2020 04:41:39 +0000
Message-ID: <94074.rc463921318@nixpkgs.nixlore.dev>
In-Reply-To: <94074.patch.bcb92f53d59b@nixpkgs.nixlore.dev>
References: <94074@nixpkgs.nixlore.dev> <94074.patch.bcb92f53d59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94074#discussion_r463921318
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/as-tree/default.nix b/pkgs/tools/misc/as-tree/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "jez";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0c0g32pkyhyvqpgvzlw9244c80npq6s8mxy3may7q4qyd7hi3dz5";
> +  };
> +
> +  cargoSha256 = "0g3x76l251g82jrd194whdsfxzlg45bhr1y6bjjfc79viz9mrr87";
> +  cargoPatches = [ ./cargo-lock.patch ];

As far as I understand the purpose of this patch is to update the erroneous version of as-tree in Cargo.lock but it also updates the (minor) versions of other crates.
Might I suggest updating the `rev` in `fetchFromGitHub` to use the [upstream fix](https://github.com/jez/as-tree/commit/c82bab213ad11fa52a7827146b506f44aeef4c25) instead? I (personally) think it's cleaner.
