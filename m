From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: add darwin support
Date: Wed, 27 Oct 2021 11:23:44 +0000
Message-ID: <141413.rc737366634@nixpkgs.nixlore.dev>
In-Reply-To: <141413.patch.af48cf2b806f@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev> <141413.patch.af48cf2b806f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413#discussion_r737366634
X-GitHub-Login: SuperSandro2000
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

Isn't this the default?
