From: "r0hit05" <r0hit05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Mon, 28 Aug 2023 06:15:57 +0000
Message-ID: <249464.rc1306954180@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305962133@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305962133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1306954180
X-GitHub-Login: r0hit05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/packages/kikit.nix b/pkgs/applications/science/electronics/kicad/packages/kikit.nix
> @@ -0,0 +1,45 @@
> [...]
> +  targetSpec = targetSpecs.${package};
> +in
> +stdenv.mkDerivation {
> +  name = "kicadpackage-${package}";
> +  inherit (kikit) src version;
> +
> +  nativeBuildInputs = [ python bc zip ];
> +  propagatedBuildInputs = [ kikit ];

We are pretty sure this is necessary for the KiCad python interpreter to be able to import KiKit at runtime. See our comment above for more information.
