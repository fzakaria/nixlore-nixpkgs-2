From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hcoord: fix build
Date: Fri, 31 Jul 2020 19:06:58 +0000
Message-ID: <93469.rc463782456@nixpkgs.nixlore.dev>
In-Reply-To: <93469.patch.ac3de2a6c7f1@nixpkgs.nixlore.dev>
References: <93469@nixpkgs.nixlore.dev> <93469.patch.ac3de2a6c7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93469#discussion_r463782456
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1461,4 +1461,15 @@ self: super: {
>      };
>    };
>  
> +  # Remove when https://github.com/danfran/hcoord/pull/8 is merged and a new
> +  # release is published to Hackage.
> +  hcoord = overrideSrc super.hcoord ({

Please don't override the source for the entire package. Instead, please apply the necessary changes as patches to the official release tarball. This approach has the advantage that the patches will *fail* when a new version comes out and this is a good reminder for us to remove the override.
