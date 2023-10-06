From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: generate bootstrap tools for musl
Date: Fri, 06 Oct 2023 16:27:35 +0000
Message-ID: <258564.rc1348947876@nixpkgs.nixlore.dev>
In-Reply-To: <258564.rc1344229566@nixpkgs.nixlore.dev>
References: <258564@nixpkgs.nixlore.dev> <258564.rc1344229566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258564#discussion_r1348947876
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

I've had a go at the first one, but it's too much work.  Maybe one day.  It would also have some other drawbacks, like renaming every single Hydra job.  I'll see how feasible the second one is.
