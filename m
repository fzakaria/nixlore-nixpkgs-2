From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: fix static linking
Date: Fri, 25 Jun 2021 23:35:44 +0000
Message-ID: <109112.rc659083140@nixpkgs.nixlore.dev>
In-Reply-To: <109112.rc555790408@nixpkgs.nixlore.dev>
References: <109112@nixpkgs.nixlore.dev> <109112.rc555790408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109112#discussion_r659083140
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -53,8 +53,56 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    cat << EOF >> auparse/interpret.c
> +    #pragma weak aulookup_destroy_uid_list
> +    #pragma weak interpret
> +    #pragma weak audit_strsplit_r
> +    EOF
> +  '' + stdenv.lib.optionalString stdenv.targetPlatform.isStatic ''
> +    export LDFLAGS=-Wl,--whole-archive

>Does the same apply to LDFLAGS?

Sorry, I saw this only now.

The same does not apply to `LDFLAGS`; setting `LDFLAGS` is fine because it's picked up by the build system (`autoconf` here, whose main configuration method is via these environment variables).

Only the `NIX_*FLAGS` are sneaked past the build systems directly to the linker.
