From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Sat, 29 May 2021 18:47:43 +0000
Message-ID: <124887.rc641972000@nixpkgs.nixlore.dev>
In-Reply-To: <124887.rc641971587@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev> <124887.rc641971587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#discussion_r641972000
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -11,7 +11,7 @@
>  { nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; revision = "0000000000000000000000000000000000000000"; }
>  , officialRelease ? false
>    # The platforms for which we build Nixpkgs.
> -, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
> +, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]

limitedSupportedSystems is a misnomer, as it won't build any packages if we put it only there.

limitedSupportedSystems will only build bootstrap tooling: https://hydra.nixos.org/eval/1673896?filter=.i686-linux&compare=1673856&full=#tabs-still-succeed
