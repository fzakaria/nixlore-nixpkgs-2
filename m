From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Wed, 04 Jan 2023 18:11:29 +0000
Message-ID: <180653.rc1061759356@nixpkgs.nixlore.dev>
In-Reply-To: <180653.patch.6baa1be94215@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.patch.6baa1be94215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1061759356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
> @@ -16,28 +19,37 @@
> [...]
>      flex
>    ];
>  
> +  broker = callPackage ./broker { };
> +
>    buildInputs = [
> +    broker
> +    spicy-parser-generator

If the binary is run from it, it must go to nativeBuildInputs.
