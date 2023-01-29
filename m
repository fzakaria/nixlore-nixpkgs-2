From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: 2.0 -> 2.1
Date: Sun, 29 Jan 2023 17:02:20 +0000
Message-ID: <213026.rc1090012765@nixpkgs.nixlore.dev>
In-Reply-To: <213026.rc1089673623@nixpkgs.nixlore.dev>
References: <213026@nixpkgs.nixlore.dev> <213026.rc1089673623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213026#discussion_r1090012765
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37203,6 +37203,8 @@ with pkgs;
>    dump = callPackage ../tools/backup/dump { };
>  
>    dxvk = callPackage ../misc/dxvk { };
> +  dxvk_1 = callPackage ../misc/dxvk/dxvk.nix { dxvkVersion = "1.10"; };
> +  dxvk_2 = callPackage ../misc/dxvk/dxvk.nix { dxvkVersion = "2.1"; };

`dxvk_1` and `dxvk_2` are the native libraries. `dxvk` is the derivation with the setup script. It was originally the only one, but with the merging of native support in 2.0, I wanted to provide Linux builds without breaking the previous derivation. This also allows for users with older hardware to continue using `dxvk_1` if that works better for them.

I pushed a commit to update the description on `dxvk` to indicate that it’s the setup script.
