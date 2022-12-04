From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: allow building with pthread support
Date: Sun, 04 Dec 2022 12:28:30 +0000
Message-ID: <194443.rc1038962279@nixpkgs.nixlore.dev>
In-Reply-To: <194443.rc1025828398@nixpkgs.nixlore.dev>
References: <194443@nixpkgs.nixlore.dev> <194443.rc1025828398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194443#discussion_r1038962279
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfs/default.nix b/pkgs/development/libraries/libnfs/default.nix
> @@ -13,6 +13,18 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/sahlberg/libnfs/commit/34d6fe37e986da5b0ced86cd028a88e482537d5a.patch";
> +      sha256 = "sha256-i7mi+TVdkLb4MztT5Ic/Q8XBIWk9lo8v5bNjHOr6LaI=";
> +    })
> +  ];
> +
> +  configureFlags = [
> +    "--enable-pthread"

@SuperSandro2000 I've made a PR to `libnfs` to fix the deprecation warnings on modern macOS: https://github.com/sahlberg/libnfs/pull/403

I'll update this PR to disable `werror` on macOS if the PR is not accepted upstream.
