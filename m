From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Wed, 05 Oct 2022 21:16:13 +0000
Message-ID: <194457.rc988361207@nixpkgs.nixlore.dev>
In-Reply-To: <194457.rc988340773@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.rc988340773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r988361207
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  preBuild = ''
> +    patchShebangs .
> +  '';
> +
> +  src = fetchurl {
> +    url = "https://download.libguestfs.org/${pname}/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-G9l5sG5g5kMlSXzg0GX8+Et7M9/k2dRLMBgsMI4MaxA=";
> +  };

Sorry, I wasn't specific on this. I just wanted to say that pretty much all of other packages in Nixpkgs have the `src` block right after the `version`. I think it would be better to follow this so that peoples' expectations are met regarding the location of that block. Well, at least I look for `src` there.
