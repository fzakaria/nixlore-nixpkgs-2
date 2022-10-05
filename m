From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Wed, 05 Oct 2022 12:46:35 +0000
Message-ID: <194070.rc987880561@nixpkgs.nixlore.dev>
In-Reply-To: <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r987880561
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/owofetch/default.nix b/pkgs/tools/misc/owofetch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "owofetch";
> +
> +  buildInputs = lib.optionals stdenvNoCC.isDarwin [
> +    Foundation
> +    DiskArbitration
> +  ];

Could you move this to below the `src`/`cargoSha256` definitions?
