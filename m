From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Wed, 15 Feb 2023 15:53:03 +0000
Message-ID: <215330.rc1107310158@nixpkgs.nixlore.dev>
In-Reply-To: <215330.patch.f645f1ce98ac@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.patch.f645f1ce98ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1107310158
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -488,12 +489,13 @@ self: super: {
> [...]
>    himalaya-vim = super.himalaya-vim.overrideAttrs (old: {
> -    postPatch = ''
> -      substituteInPlace plugin/himalaya.vim \
> -        --replace "if !executable('himalaya')" "if v:false"
> -      substituteInPlace autoload/himalaya/request.vim \
> -        --replace "'himalaya" "'${himalaya}/bin/himalaya"
> -    '';
> +    buildInputs = [ himalaya ];

This all looks good though. Great to see we don't have to patch the package to get those boolean checks now!
