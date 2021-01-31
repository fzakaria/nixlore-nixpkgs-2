From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Sun, 31 Jan 2021 17:37:55 +0000
Message-ID: <105896.rc567458716@nixpkgs.nixlore.dev>
In-Reply-To: <105896.patch.7b61164e5706@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev> <105896.patch.7b61164e5706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r567458716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6729,12 +6729,12 @@ in
> [...]
> -      hpnSupport = false;
> -      etcDir = "/etc/ssh";
> -      pam = if stdenv.isLinux then pam else null;
> -    };
> +  inherit (callPackages ../tools/networking/openssh {
> +    hpnSupport = false;
> +    etcDir = "/etc/ssh";
> +    pam = if stdenv.isLinux then pam else null;

This is not the cleanest way because packages shouldn't be overwritten with null. I would prefer a withPam or enablePam flag. This is could be done in a separate PR.
