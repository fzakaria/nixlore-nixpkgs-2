From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 11:06:18 +0000
Message-ID: <193216.rc1040828118@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040702711@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040702711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040828118
X-GitHub-Login: jakubgs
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

Yes, I'm aware sometimes Nimbus uses patched versions of Nim. In that case I would simply refer to that specific patched version in the top-level file, rather than a released verison.
