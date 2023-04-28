From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: 1.21.0 -> 1.30.0
Date: Fri, 28 Apr 2023 08:24:10 +0000
Message-ID: <220687.rc1180088204@nixpkgs.nixlore.dev>
In-Reply-To: <220687.rc1179479160@nixpkgs.nixlore.dev>
References: <220687@nixpkgs.nixlore.dev> <220687.rc1179479160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220687#discussion_r1180088204
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sharness/default.nix b/pkgs/development/libraries/sharness/default.nix
> @@ -41,11 +41,13 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  passthru.SHARNESS_TEST_SRCDIR = finalAttrs.finalPackage + "/share/sharness";

First, being a passthru and not being a shell variable, I would suspect that $out is just wrong here. Second, this variable must point to the resulting store path after all overrides have been applied. Overriding sharness with augmented test functions belongs to the package's API.
