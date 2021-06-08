From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.websockets: 8.1 -> 9.1
Date: Tue, 08 Jun 2021 17:08:28 +0000
Message-ID: <123283.rc647635475@nixpkgs.nixlore.dev>
In-Reply-To: <123283.rc647404234@nixpkgs.nixlore.dev>
References: <123283@nixpkgs.nixlore.dev> <123283.rc647404234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123283#discussion_r647635475
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -14,6 +18,12 @@ python3Packages.buildPythonApplication rec {
> [...]
>      # tweak version requirements to what's available in Nixpkgs
>      ./dependencies.patch
> +    # Allow later websockets release, https://github.com/Chia-Network/chia-blockchain/pull/6304
> +    (fetchpatch {
> +      name = "later-websockets.patch";
> +      url = "https://github.com/Chia-Network/chia-blockchain/commit/a188f161bf15a30e8e2efc5eec824e53e2a98a5b.patch";
> +      sha256 = "0rws7fhxmca3d5w0bkygx8scvzah3yvb3yfhn05qmp73mn3pmcb1";
> +    })

Fixed, thanks.
