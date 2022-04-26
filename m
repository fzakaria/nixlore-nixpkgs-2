From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: prune old versions; restructure
Date: Tue, 26 Apr 2022 00:50:47 +0000
Message-ID: <166447.rc858131474@nixpkgs.nixlore.dev>
In-Reply-To: <166447.rc858097858@nixpkgs.nixlore.dev>
References: <166447@nixpkgs.nixlore.dev> <166447.rc858097858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166447#discussion_r858131474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14660,12 +14660,8 @@ with pkgs;
> [...]
> -  inherit (callPackage ../tools/admin/ansible { })
> -    ansible
> -    ansible_2_8
> -    ansible_2_9
> -    ansible_2_10
> -    ansible_2_11;
> +  ansible = ansible_2_12;
> +  ansible_2_12 = python3Packages.toPythonApplication python3Packages.ansible-core;

but neither me nor mweinelt want to maintain more versions than necessary.
