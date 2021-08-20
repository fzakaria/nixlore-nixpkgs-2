From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix toRustTarget for windows
Date: Fri, 20 Aug 2021 13:26:30 +0000
Message-ID: <134946.rc692944800@nixpkgs.nixlore.dev>
In-Reply-To: <134946.rc692911123@nixpkgs.nixlore.dev>
References: <134946@nixpkgs.nixlore.dev> <134946.rc692911123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134946#discussion_r692944800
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

nvm, didn't notice the `with`
