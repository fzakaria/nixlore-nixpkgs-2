From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: generate bootstrap tools for musl
Date: Thu, 05 Oct 2023 08:39:26 +0000
Message-ID: <258564.rc1347027070@nixpkgs.nixlore.dev>
In-Reply-To: <258564.rc1344229566@nixpkgs.nixlore.dev>
References: <258564@nixpkgs.nixlore.dev> <258564.rc1344229566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258564#discussion_r1347027070
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -11,8 +11,8 @@
>  { nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; revision = "0000000000000000000000000000000000000000"; }
>  , officialRelease ? false
>    # The platforms for which we build Nixpkgs.
> -, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]
> -, limitedSupportedSystems ? [ "i686-linux" ]
> +, supportedSystems ? [ "x86_64-unknown-linux-gnu" "x86_64-apple-darwin" "aarch64-unknown-linux-gnu" "aarch64-apple-darwin" ]
> +, limitedSupportedSystems ? [ "aarch64-unknown-linux-musl" "i686-unknown-linux-gnu" "x86_64-unknown-linux-musl" ]

Okay, this gets a bit complicated.

We have two options here:

- Change _all_ hydra jobs to be keyed on configs, so that pkgs/top-level/release-lib.nix can consistently use configs.
- Have release-lib.nix take _either_ configs or systems, and use some extra elaboration to (potentially lossily) convert between them.

What do we want to do?
