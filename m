From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 01:20:04 +0000
Message-ID: <176464.rc891832187@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.79d349b0877c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r891832187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17565,7 +17565,10 @@ with pkgs;
>    gns3-gui = gns3Packages.guiStable;
>    gns3-server = gns3Packages.serverStable;
>  
> -  gobject-introspection = callPackage ../development/libraries/gobject-introspection {
> +  gobject-introspection = if (stdenv.hostPlatform != stdenv.targetPlatform)

Is this a good place for something like this, as opposed to e.g. https://github.com/NixOS/nixpkgs/blob/a785565fb9f75c7361232b3da1c4384e8f0da8a2/pkgs/stdenv/cross/default.nix?
