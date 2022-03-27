From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Sun, 27 Mar 2022 14:29:04 +0000
Message-ID: <165846.rc835915867@nixpkgs.nixlore.dev>
In-Reply-To: <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.patch.687834f44d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r835915867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10988,9 +10988,11 @@ with pkgs;
> [...]
> -  openconnect_head = callPackage ../tools/networking/openconnect {
> +  openconnect_head = openconnect_unstable;
> +
> +  openconnect_unstable = callPackage ../tools/networking/openconnect {
>      inherit (darwin.apple_sdk.frameworks) PCSC;
> -    head = true;
> +    unstable = true;
>      openssl = null;

I wouldn't mind if we didn't overwrite packages to null.
