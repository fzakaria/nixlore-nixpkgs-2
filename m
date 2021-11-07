From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.time-invariance-thesis-for-L: init
Date: Sun, 07 Nov 2021 19:17:17 +0000
Message-ID: <145000.rc744303241@nixpkgs.nixlore.dev>
In-Reply-To: <145000.r799574898@nixpkgs.nixlore.dev>
References: <145000@nixpkgs.nixlore.dev> <145000.r799574898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145000#discussion_r744303241
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/smpl/default.nix b/pkgs/development/coq-modules/smpl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  release."8.10".sha256 = "sha256-TUfTZKBgrSOT6piXRViHSGPE9NSj3bGx2XBIw6YCcEs=";
> +  release."8.12".sha256 = "sha256-UQbDHLVBKYk++o+Y2B6ARYRYGglytsnXhguwMatjOHg=";
> +  release."8.13".sha256 = "sha256-HxQBaIE2CjyfG4GoIXprfehqjsr/Z74YdodxMmrbzSg=";
> +  releaseRev = v: "v${v}";
> +
> +  inherit version;
> +  defaultVersion = with versions; switch coq.version [
> +    { case = isGe "8.13"; out = "8.13"; }

This does not build with 8.14, does it?
