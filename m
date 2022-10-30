From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Sun, 30 Oct 2022 10:10:08 +0000
Message-ID: <198311.rc1008825935@nixpkgs.nixlore.dev>
In-Reply-To: <198311.rc1008816023@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev> <198311.rc1008816023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#discussion_r1008825935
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

ok I understand. Then the change looks sensible to me, and if things build with it then go for it.
