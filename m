From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] support multiple major version of go package
Date: Fri, 25 Sep 2020 04:04:01 +0000
Message-ID: <98632.rc494734872@nixpkgs.nixlore.dev>
In-Reply-To: <98632.patch.baa9726c0579@nixpkgs.nixlore.dev>
References: <98632@nixpkgs.nixlore.dev> <98632.patch.baa9726c0579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98632#discussion_r494734872
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -48,26 +48,58 @@ let
> [...]
> +      }) (goDep.otherMajorVersions or []);
> +
> +      main = fetchSrc goDep.fetch;
> +
> +      combined = stdenv.mkDerivation {
> +        inherit (main) name;
> +
> +        unpackCmd = "cp -r $curSrc/* ./";

Since you override the behavior of unpackFile here, would it not more readable to just inline the `cp` command to make it easier to read?
