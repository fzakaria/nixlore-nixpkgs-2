From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] support multiple major version of go package
Date: Fri, 25 Sep 2020 04:00:26 +0000
Message-ID: <98632.rc494734097@nixpkgs.nixlore.dev>
In-Reply-To: <98632.patch.baa9726c0579@nixpkgs.nixlore.dev>
References: <98632@nixpkgs.nixlore.dev> <98632.patch.baa9726c0579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98632#discussion_r494734097
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -48,26 +48,56 @@ let
> [...]
> +      combined = stdenv.mkDerivation {
> +        inherit (main) name;
> +
> +        unpackPhase = ''
> +          unpackFile "${main}"
> +        '' + lib.flip lib.concatMapStrings otherMajorVersions (drv: ''
> +          mkdir ./${drv.majorVersion}
> +          pushd ./${drv.majorVersion}

Sorry I just took the liberty to push my untested changes, since I don't have an example to test this and the time to find one. But this variant seems to be closer to your intention. If not, feel free to revert or adapt the last commit that I made.
