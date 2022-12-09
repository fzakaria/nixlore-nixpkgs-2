From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -mtune= validation, add ARM, add fallbacks
Date: Fri, 09 Dec 2022 09:05:22 +0000
Message-ID: <205091.rc1044230825@nixpkgs.nixlore.dev>
In-Reply-To: <205091.patch.fe0455776c64@nixpkgs.nixlore.dev>
References: <205091@nixpkgs.nixlore.dev> <205091.patch.fe0455776c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205091#discussion_r1044230825
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -102,6 +102,51 @@ let
> [...]
> +       else if isClang then
> +         {
> +           cortex-a53             = versionAtLeast ccVersion "3.9"; # llvm dfc5d1
> +         }.${tune} or false
> +       else false)
> +    else if targetPlatform.isPower then
> +      # powerpc does not support -march
> +      true

Does that mean PPC will accept all mtune flags? That doesn't seem right to me.
