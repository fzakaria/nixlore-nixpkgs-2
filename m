From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: add darwin support
Date: Thu, 28 Oct 2021 00:10:51 +0000
Message-ID: <141413.rc737931474@nixpkgs.nixlore.dev>
In-Reply-To: <141413.rc737366634@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev> <141413.rc737366634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413#discussion_r737931474
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -59,8 +31,66 @@ stdenv.mkDerivation rec {
> [...]
> +    dontWrapQtApps = true;
> +  };
> +
> +  darwin = stdenv.mkDerivation {
> +    inherit pname version src meta;
> +    nativeBuildInputs = [ unzip ];
> +
> +    sourceRoot = ".";

You are right. Will fix.
Also, I see a ton of `sourceRoot = "."` on various pkgs. Does it make sense to prune them as well?
