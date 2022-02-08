From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Tue, 08 Feb 2022 23:39:21 +0000
Message-ID: <158613.rc802150418@nixpkgs.nixlore.dev>
In-Reply-To: <158613.rc802085204@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.rc802085204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r802150418
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,23 +1,45 @@
> [...]
> +      platformUrlSuffix =
> +        if stdenv.isx86_64 && (stdenv.isLinux || stdenv.isDarwin)
> +        then ""
> +        else
> +          if stdenv.isAarch64 && (stdenv.isLinux || stdenv.isDarwin)
> +          then "-aarch64"
> +          else throw "Hadoop does not currently support ${stdenv.system}.";
> +    in

Does <https://github.com/NixOS/nixpkgs/pull/158613/commits/a24835e6c6cb5e6a96d5fd0ec625abb64894cfb0> handle it better?
