From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Thu, 08 Dec 2022 11:57:41 +0000
Message-ID: <204840.rc1043273065@nixpkgs.nixlore.dev>
In-Reply-To: <204840.rc1042553204@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.rc1042553204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1043273065
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -247,16 +247,7 @@ let
> [...]
> -  # of not providing full type checking (part of the type check is
> -  # done by the module evaluation itself). Therefore, the checks
> -  # will not recurse into attributes.
> -  # We still provide the full type for documentation
> -  # purposes and in the hope that they will be used eventually.
> -  # See https://github.com/NixOS/nixpkgs/pull/191171 for an attempt
> -  # to fix this, or mkOptionType in lib/types.nix for more information.
> +  # TODO make this into a proper module and use the generic option documentation generation?

You're right. We should be checking type outputs, not type inputs, and there's not type method for that yet.
