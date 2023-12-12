From: "fd" <fd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-browsers: move to their own file
Date: Tue, 12 Dec 2023 15:02:21 +0000
Message-ID: <249738.rc1424134397@nixpkgs.nixlore.dev>
In-Reply-To: <249738.rc1411901125@nixpkgs.nixlore.dev>
References: <249738@nixpkgs.nixlore.dev> <249738.rc1411901125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249738#discussion_r1424134397
X-GitHub-Login: fd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/browsers.nix b/pkgs/development/web/playwright/browsers.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '');
> +
> +  browsers-mac = stdenv.mkDerivation {
> +    pname = "playwright-browsers";
> +    inherit (playwright-driver) version;
> +
> +    dontUnpack = true;
> +

This bit us today as well. Adding `cacert` fixes the issue.
