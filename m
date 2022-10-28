From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add darwin support
Date: Fri, 28 Oct 2022 01:47:21 +0000
Message-ID: <197959.rc1007527285@nixpkgs.nixlore.dev>
In-Reply-To: <197959.patch.f5c5d4250420@nixpkgs.nixlore.dev>
References: <197959@nixpkgs.nixlore.dev> <197959.patch.f5c5d4250420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197959#discussion_r1007527285
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2029,9 +2029,11 @@ with pkgs;
> [...]
> -  android-tools = lowPrio (callPackage ../tools/misc/android-tools {
> -    stdenv = if stdenv.targetPlatform.isAarch64 then gcc10Stdenv else stdenv;
> -  });
> +  android-tools = lowPrio (darwin.apple_sdk_11_0.callPackage ../tools/misc/android-tools
> +    (lib.optionalAttrs (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isLinux) {
> +      stdenv = gcc10Stdenv;
> +    }));
> +

Can you drop the extraneous new line here?

(Also: was it intentional to not balance the alignment on that last line?)
