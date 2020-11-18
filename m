From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsniff: fix src
Date: Wed, 18 Nov 2020 22:31:23 +0000
Message-ID: <104177.rc526467137@nixpkgs.nixlore.dev>
In-Reply-To: <104177.patch.e875f355e34b@nixpkgs.nixlore.dev>
References: <104177@nixpkgs.nixlore.dev> <104177.patch.e875f355e34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104177#discussion_r526467137
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dsniff/default.nix b/pkgs/tools/networking/dsniff/default.nix
> @@ -49,7 +49,7 @@ in stdenv.mkDerivation {
>      domain = "salsa.debian.org";
>      owner = "pkg-security-team";
>      repo = "dsniff";
> -    rev = "debian%2F2.4b1%2Bdebian-29"; # %2B = urlquote("+"), %2F = urlquote("/")
> +    rev = "debian/2.4b1+debian-29"; # %2B = urlquote("+"), %2F = urlquote("/")

The comment is no longer needed.
We can use macro for the version.
```suggestion
    rev = "debian/${version}+debian-29";
```

:warning: This change requires to add ` rec` after `stdenv.mkDerivation` above
