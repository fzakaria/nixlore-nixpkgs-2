From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 30 Jul 2023 16:52:04 +0000
Message-ID: <246115.rc1278591423@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1278478351@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1278478351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1278591423
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/default.nix b/pkgs/pkgs-lib/tests/default.nix
> @@ -17,6 +17,7 @@ let
>        jdk11 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk11_headless; };
>        jdk17 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk17_headless; };
>      };
> +    libconfig = pkgs.callPackage ../formats/libconfig/tests.nix { };

I think it's the reason behind the eval error. `callPackage` silently adds `override` and `overrideAttrs` to something which isn't an attrset, and it causes ofBorg to complain. I'll restructure it a bit.
