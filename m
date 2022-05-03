From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/plasma: 5.24.4 -> 5.24.5
Date: Tue, 03 May 2022 20:27:49 +0000
Message-ID: <171410.rc864207898@nixpkgs.nixlore.dev>
In-Reply-To: <171410.patch.61ac5be0b0f0@nixpkgs.nixlore.dev>
References: <171410@nixpkgs.nixlore.dev> <171410.patch.61ac5be0b0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171410#discussion_r864207898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/presage/default.nix b/pkgs/development/libraries/presage/default.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
>        sha256 = "0243nx1ygggmsly7057vndb4pkjxg9rpay5gyqqrq9jjzjzh63dj";
>      })
>      ./fixed-cppunit-detection.patch
> +    # fix gcc11 build
> +    (fetchpatch {
> +      url = "https://build.opensuse.org/public/source/openSUSE:Factory/presage/presage-0.9.1-gcc11.patch?rev=3f8b4b19c99276296d6ea595cc6c431f";
> +      sha256 = "sha256-pLrIFXvJHRvv4x9gBIfal4Y68lByDE3XE2NZNiAXe9k=";

```suggestion
      name = "presage-0.9.1-gcc11.patch";
      url = "https://build.opensuse.org/public/source/openSUSE:Factory/presage/presage-0.9.1-gcc11.patch?rev=3f8b4b19c99276296d6ea595cc6c431f";
      sha256 = "...";
```
