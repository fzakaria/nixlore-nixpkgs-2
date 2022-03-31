From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Thu, 31 Mar 2022 06:40:40 +0000
Message-ID: <166451.rc839233811@nixpkgs.nixlore.dev>
In-Reply-To: <166451.patch.8cd9c041b405@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev> <166451.patch.8cd9c041b405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#discussion_r839233811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -23,23 +23,17 @@ assert splitStaticOutput -> static;
> [...]
> -    # https://github.com/madler/zlib/commit/5c44459c3b28a9bd3283aaceab7c615f8020c531
> -    ./CVE-2018-25032-1.patch
> -    # https://github.com/madler/zlib/commit/4346a16853e19b45787ce933666026903fb8f3f8
> -    ./CVE-2018-25032-2.patch
> -  ] ++ lib.optionals stdenv.hostPlatform.isCygwin [
> +  patches = lib.optionals stdenv.hostPlatform.isCygwin [
>      ./disable-cygwin-widechar.patch
>    ];

I am force pushing the removal of this patch in a few minutes because it got upstreamed, too.
