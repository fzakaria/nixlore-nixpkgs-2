From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 26 Jul 2023 08:16:28 +0000
Message-ID: <244152.rc1274547185@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1271353451@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1271353451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1274547185
X-GitHub-Login: michaelCTS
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

Oh, I see. The reason for doing it this way is because of the `extractDarwinApp`. Were a linux version to be introduced, it would require creating a new derivation, and IMO it would be better for that to be a separate file.
I imagine that would require a common meta attrset.

We can let the linux packager find out how to handle that. I'll just return the darwin package for now.
