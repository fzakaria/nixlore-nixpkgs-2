From: "orthros" <orthros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Fri, 06 Aug 2021 16:33:31 +0000
Message-ID: <132847.rc684363911@nixpkgs.nixlore.dev>
In-Reply-To: <132847.rc684015844@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.rc684015844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r684363911
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  unpackPhase = ''
> +    mkdir -p $out
> +    unzip -d $out $src
> +  '';
> +
> +
> +  libPath = lib.makeLibraryPath [ stdenv.cc.cc ];

We don't; this got borked from a bad `scp` thanks for the catch.
