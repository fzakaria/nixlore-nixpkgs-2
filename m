From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix toRustTarget for windows
Date: Fri, 20 Aug 2021 12:36:29 +0000
Message-ID: <134946.rc692911123@nixpkgs.nixlore.dev>
In-Reply-To: <134946.patch.d89c29deb8ae@nixpkgs.nixlore.dev>
References: <134946@nixpkgs.nixlore.dev> <134946.patch.d89c29deb8ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134946#discussion_r692911123
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -38,8 +38,11 @@
>        "armv5tel" = "armv5te";
>        "riscv64" = "riscv64gc";
>      }.${cpu.name} or cpu.name;
> +    vendor_ = platform.rustc.platform.vendor or {
> +      "w64" = "pc";
> +    }.${vendor.name} or vendor.name;

Perhaps it's just a bit too early for me, but I don't see a `vendor` var in scope anywhere, so wouldn't this always fail in both cases?
