From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Sat, 22 Jul 2023 22:07:19 +0000
Message-ID: <244152.rc1271353451@nixpkgs.nixlore.dev>
In-Reply-To: <244152.patch.5f5e9600e882@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.patch.5f5e9600e882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1271353451
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
> @@ -0,0 +1,8 @@
> +{
> +  callPackage,
> +  stdenv,
> +}:
> +if stdenv.isDarwin
> +then callPackage ./darwin.nix {}
> +else throw "chromium-bin has not been packaged for linux. use chromium instead"

This deviates from the common pattern of listing supported platforms explicitly in `meta.platforms`. I think that's better than going with a custom solution.
