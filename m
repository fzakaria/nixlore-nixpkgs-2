From: "arnetheduck" <arnetheduck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 09:31:36 +0000
Message-ID: <193216.rc1040714081@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040702711@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040702711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040714081
X-GitHub-Login: arnetheduck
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

well, this holds true for _this_ particular version of nimbus, but it's not a sustainable way to maintain the package - ie occasionally we patch Nim itself and then checks like this will lose their meaning (it has to be the exact same hash as we used). This is also important to protect against supply chain issues, such as a compromised compiler that includes key loggers and other nasty things (not with Nim, but with other projects in the crypto space), as has happened in the past.

Nim is just "one more library" in the view of nimbus-eth2, just like libp2p or any other package in the "vendor" folder. It just happens to be the compiler, but we audit each upgrade just like anything else.
