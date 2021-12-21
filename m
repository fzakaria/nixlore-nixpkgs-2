From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] allow extra args to be passed to mkExt4Fs
Date: Tue, 21 Dec 2021 20:00:26 +0000
Message-ID: <151408.rc773409298@nixpkgs.nixlore.dev>
In-Reply-To: <151408.rc772646185@nixpkgs.nixlore.dev>
References: <151408@nixpkgs.nixlore.dev> <151408.rc772646185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151408#discussion_r773409298
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -33,6 +32,15 @@ in
>    ];
>  
>    options.sdImage = {
> +    makeFsExtraArgs = mkOption {
> +      default = {
> +        compressImage = true;
> +      };

I do believe `sdImage.compressImage` does __one__ thing ATM, it compresses the final image. However the intermediate ext4 partition is always compressed, that's the issue described in https://github.com/NixOS/nixpkgs/issues/151359. I'm fine with whatever solution allows to not call `zstd` at all.
