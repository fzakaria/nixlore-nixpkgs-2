From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 09:30:42 +0000
Message-ID: <193216.rc1040713129@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040082015@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040082015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040713129
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # WARNING: Version 1.6.10 is known to be stable.
> +  makeFlags = makeTargets ++ [ "USE_SYSTEM_NIM=1" ];
> +
> +  # Generate the nimbus-build-system.paths file.
> +  configurePhase = ''
> +    patchShebangs scripts > /dev/null
> +    patchShebangs vendor/nimbus-build-system/scripts > /dev/null
> +    make nimbus-build-system-paths

Nice.
