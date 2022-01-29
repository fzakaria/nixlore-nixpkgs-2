From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 29 Jan 2022 02:02:22 +0000
Message-ID: <144306.rc794983507@nixpkgs.nixlore.dev>
In-Reply-To: <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r794983507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17912,6 +17914,19 @@ let
> [...]
> +  GraphicsMagick = buildPerlPackage {
> +    pname = "GraphicsMagick";
> +    version = "1.3.36";
> +
> +    buildInputs = [ pkgs.graphicsmagick ];
> +    outputs = [ "out" "dev" ]; # no devdoc
> +    unpackPhase = ''
> +      cp -r ${pkgs.graphicsmagick} $out

Could we symlink this?
