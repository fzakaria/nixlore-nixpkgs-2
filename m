From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Sun, 30 Oct 2022 08:58:03 +0000
Message-ID: <198311.rc1008816023@nixpkgs.nixlore.dev>
In-Reply-To: <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev> <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#discussion_r1008816023
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -68,15 +68,37 @@ in {
> [...]
> +
> +          [target."${shortTarget}"]
> +          "linker" = "${ccForHost}"
>            "rustflags" = [ "-C", "target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static" ]
> +
> +          [unstable]
> +          host-config = true
> +          target-applies-to-host = true

I'm very puzzled as to why you set target-applies-to-host to true: the doc says
> It requires the -Zhost-config and -Ztarget-applies-to-host command-line options to be set, and that target-applies-to-host = false is set in the Cargo configuration file.

https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#host-config
