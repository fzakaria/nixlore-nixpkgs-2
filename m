From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Fri, 26 May 2023 19:34:38 +0000
Message-ID: <234070.rc1207248942@nixpkgs.nixlore.dev>
In-Reply-To: <234070.patch.013acf2396f4@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.patch.013acf2396f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1207248942
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -2,53 +2,63 @@
> [...]
> +      TEST_LIB=$PWD/lib bash lib/tests/sources.sh
> +
> +      mkdir $out
> +      echo success > $out/${nix.version}
> +    '';
> +
> +in
> +  pkgs.symlinkJoin {

Just `recurseIntoAttrs` would be nice. That way you can run all of them, or just the nix version you're interested in.
