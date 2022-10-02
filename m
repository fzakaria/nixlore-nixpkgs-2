From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix buildVimPlugin to use pname instead of name
Date: Sun, 02 Oct 2022 21:07:22 +0000
Message-ID: <194065.rc985296905@nixpkgs.nixlore.dev>
In-Reply-To: <194065.rc985256724@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev> <194065.rc985256724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065#discussion_r985296905
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -9,7 +9,8 @@
>  
>  rec {
>    buildVimPlugin = attrs@{
> -    name ? "${attrs.pname}-${attrs.version}",
> +    pname,
> +    version ? "«version-missing»",

Just look at how it's done in the manual. That's exactly how many people do it. Which makes sense because it's in the manual. But yeah I guess that I could also set it to master. Just don't know why it'd be necessary then
