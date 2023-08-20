From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing/driver: Copy cross fix from `modules/misc/nixpkgs.nix`
Date: Sun, 20 Aug 2023 09:17:25 +0000
Message-ID: <250318.rc1299342584@nixpkgs.nixlore.dev>
In-Reply-To: <250318.patch.053e69578fc1@nixpkgs.nixlore.dev>
References: <250318@nixpkgs.nixlore.dev> <250318.patch.053e69578fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250318#discussion_r1299342584
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -175,7 +175,7 @@ in
>    };
>  
>    config = {
> -    _module.args.hostPkgs = config.hostPkgs;
> +    _module.args.hostPkgs = config.hostPkgs.__splicedPackages;

@roberth 
Is https://github.com/nixos/nixpkgs/commit/a742767bafecf0644585309b744e24f90cdff207 relevant for the tests, should I copy it too?
