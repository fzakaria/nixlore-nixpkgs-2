From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Thu, 04 Feb 2021 15:24:24 +0000
Message-ID: <105896.rc570311954@nixpkgs.nixlore.dev>
In-Reply-To: <105896.rc567458716@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev> <105896.rc567458716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r570311954
X-GitHub-Login: midchildan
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

I added a `withPam` option.
