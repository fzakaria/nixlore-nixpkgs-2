From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: Fix
Date: Wed, 24 May 2023 17:16:57 +0000
Message-ID: <233837.rc1204532609@nixpkgs.nixlore.dev>
In-Reply-To: <233837.rc1204442404@nixpkgs.nixlore.dev>
References: <233837@nixpkgs.nixlore.dev> <233837.rc1204442404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233837#discussion_r1204532609
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -215,11 +213,21 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper ${jdk}/bin/java $out/bin/mindustry-server \
>        --add-flags "-jar $out/share/mindustry-server.jar"
> +  '';
> +
> +  installPhase = with lib; ''
> +    runHook preInstall
> +  '' + optionalString enableClient ''
> +    runHook installClient

Hrm.  It seems fine to me, but it does indeed look unprecedented.  I agree with the sentiment of being thoughtful around precedents.  This is a simple problem with multiple simple fixes.  It ought not require deep thought.  I'll use a different simple fix.

`eval "$installClient"` does the same thing as `runHook` without invoking the weighty concept of _Hook_, but is also unprecedented, so I'll not suggest that.

Looking around, I found a slightly better convention for nested conditional string concatenation: Use ${} string interpolation to get new scopes ([example](https://github.com/NixOS/nixpkgs/blob/87f9156865ab09e3bde39aadb4131ae364ae704e/pkgs/development/mobile/xcodeenv/build-app.nix#L96)).  I'd still rather avoid nested conditional string concatenation, though.

--

I've updated this to use a simple `let`.  [Diff view ignoring the whitespace change from indentation](https://github.com/NixOS/nixpkgs/pull/233837/files?diff=unified&w=1). Thanks.

--

(While looking around, I noticed a few misspelled hook names & [made a PR to fix them](https://github.com/NixOS/nixpkgs/pull/233854).)
