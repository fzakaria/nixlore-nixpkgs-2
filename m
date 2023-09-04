From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Mon, 04 Sep 2023 03:17:12 +0000
Message-ID: <253034.rc1314400616@nixpkgs.nixlore.dev>
In-Reply-To: <253034.r1608702602@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev> <253034.r1608702602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#discussion_r1314400616
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dungeondraft/default.nix b/pkgs/applications/graphics/dungeondraft/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "dungeondraft";
> +  version = "1.1.0.3";
> +
> +  src = requireFile {
> +    name = "Dungeondraft-${version}-Linux64.deb";
> +    url = "https://dungeondraft.net/";
> +    sha256 = "08am7zi47qqfd9sdxp57a4qh6ln9kkdk60xgyjl1xdz80nc63w5f";

Use SRI hash instead, and use `hash` instead of `sha256` as it is more idiomatic:
```suggestion
    hash = "sha256-rvBhmAXotx6o9K8DM9ucyVIDMVGn3N50ag7jQ+I/VSE=";
```

This was obtained with:
`nix hash to-sri --type "sha256"  08am7zi47qqfd9sdxp57a4qh6ln9kkdk60xgyjl1xdz80nc63w5f`
