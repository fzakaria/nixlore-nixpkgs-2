From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Mon, 18 Apr 2022 20:17:28 +0000
Message-ID: <168826.rc852384175@nixpkgs.nixlore.dev>
In-Reply-To: <168826.rc852381630@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.rc852381630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r852384175
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -201,23 +209,44 @@ in
>          imageSize=$((rootSizeBlocks * 512 + firmwareSizeBlocks * 512 + gap * 1024 * 1024))
>          truncate -s $imageSize $img
>  
> +        visionFive=${lib.boolToString config.sdImage.visionFive}

That's one of the reasons I made this change it's own commit as well, so we could easily revert it.
It is needed, but I'll add some explanation like you ask.
