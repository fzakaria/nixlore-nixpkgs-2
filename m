From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugs: fix build on darwin
Date: Mon, 18 Jan 2021 13:27:17 +0000
Message-ID: <100216.rc559565892@nixpkgs.nixlore.dev>
In-Reply-To: <100216.patch.e010749f41c8@nixpkgs.nixlore.dev>
References: <100216@nixpkgs.nixlore.dev> <100216.patch.e010749f41c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100216#discussion_r559565892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hugs/default.nix b/pkgs/development/interpreters/hugs/default.nix
> @@ -11,18 +11,42 @@ stdenv.mkDerivation {
> [...]
>      [ (fetchurl {
> -        url = "https://aur.archlinux.org/cgit/aur.git/plain/hsbase_inline.patch?h=hugs";
> -        name = "hsbase_inline.patch";
> -        sha256 = "1h0sp16d17hlm6gj7zdbgwrjwi2l4q02m8p0wd60dp4gn9i9js0v";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/hsbase_inline.patch?h=hugs";
> +      name = "hsbase_inline.patch";
> +      sha256 = "1h0sp16d17hlm6gj7zdbgwrjwi2l4q02m8p0wd60dp4gn9i9js0v";
> +    }) ] ++ lib.optionals stdenv.isDarwin [

Please always apply all patches.
