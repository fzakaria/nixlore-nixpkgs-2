From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 19:08:53 +0000
Message-ID: <123557.rc634675384@nixpkgs.nixlore.dev>
In-Reply-To: <123557.rc634673080@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev> <123557.rc634673080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#discussion_r634675384
X-GitHub-Login: jonringer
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

IIUC, this will just add the aarch64-darwin packages to the jobset. Channel blocking is done by adding certain jobs. We should probably have a follow-up PR which at least has the fundamental packages listed so we don't ship completely broken aarch64-darwin updates. But that can be done in another PR.
