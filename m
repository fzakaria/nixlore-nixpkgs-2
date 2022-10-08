From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.5.3 -> 3.6.0
Date: Sat, 08 Oct 2022 14:24:18 +0000
Message-ID: <194800.rc990648094@nixpkgs.nixlore.dev>
In-Reply-To: <194800.rc989444076@nixpkgs.nixlore.dev>
References: <194800@nixpkgs.nixlore.dev> <194800.rc989444076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194800#discussion_r990648094
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21231,9 +21231,10 @@ with pkgs;
> [...]
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_4
> -    libressl_3_5;
> +    libressl_3_5
> +    libressl_3_6;
>  
> -  libressl = libressl_3_5;
> +  libressl = libressl_3_6;

Fair point, maybe we should update to 3.6 already then. 3.5 will still be supported upstream for half a year, but 3.4 will not, should we remove 3.4 before 22.11? I tried to build `fdvPackages` with 3.6 which failed, and `ovftool` which I couldn’t test because it requires downloading some proprietary binary externally. The one other package that explicitly uses 3.4 is `wasm-pack`, which can use 3.5. I’ll open a pull request to update it.

Edit: #195099.
