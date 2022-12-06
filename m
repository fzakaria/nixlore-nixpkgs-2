From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 21:30:08 +0000
Message-ID: <193216.rc1041479197@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040702711@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040702711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1041479197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  in [ fakeGit fakeLsbRelease which nim ];
> +
> +  enableParallelBuilding = true;
> +
> +  NIMFLAGS = lib.optionalString (!nativeBuild) " -d:disableMarchNative";
> +
> +  # WARNING: Version 1.6.10 is known to be stable.
> +  makeFlags = makeTargets ++ [ "USE_SYSTEM_NIM=1" ];

NixOS is a distribution and we generally do not want to use vendored libaries because they might be out of date, miss security patches or distro specific patches like https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/nim

IMO the pinning we are doing here is already more than we do in most packages.
