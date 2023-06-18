From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Sun, 18 Jun 2023 19:56:45 +0000
Message-ID: <238459.rc1233368929@nixpkgs.nixlore.dev>
In-Reply-To: <238459.rc1233367198@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev> <238459.rc1233367198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#discussion_r1233368929
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -355,9 +355,6 @@ buildStdenv.mkDerivation ({
>      configureFlagsArray+=("--with-mozilla-api-keyfile=$TMPDIR/mls-api-key")
>    '' + lib.optionalString (enableOfficialBranding && !stdenv.is32bit) ''
>      export MOZILLA_OFFICIAL=1
> -  '' + lib.optionalString stdenv.hostPlatform.isMusl ''
> -    # linking firefox hits the vm.max_map_count kernel limit with the default musl allocator

`pkgsMusl.firefox`
the value change won't be applied on the builder so can't test that way
