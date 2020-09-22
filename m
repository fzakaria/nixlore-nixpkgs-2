From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Tue, 22 Sep 2020 15:33:16 +0000
Message-ID: <97781.rc492834381@nixpkgs.nixlore.dev>
In-Reply-To: <97781.rc492449413@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev> <97781.rc492449413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#discussion_r492834381
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -267,6 +268,44 @@ self: super: {
> [...]
> +      sha256 = "1mch9s2fbk068q2hrxz5ksrw4b15h8vdxg1zi9ads9s4v8rb3hcg";
> +    };
> +    app = mkYarnPackage {
> +      name = "markdown-preview-app";
> +      src = "${src}/app";
> +      packageJSON = ./plugins/markdown-preview/package.json;
> +      yarnLock = ./plugins/markdown-preview/yarn.lock;
> +      yarnNix = ./plugins/markdown-preview/yarn.nix;

Yes, I had incrementally added those files and watched _ofborg_ fail. At @jonringer’s recommendation I squashed the commits into 1 so all that history is lost.

In reality all 3 files can be omitted and the plugin builds fine. It’s only these _ofborg_ tests that fail. If you look at other usages of `mkYarnPackage`  in `nixpkgs` you will notice that they have these 3 files commited:
https://github.com/NixOS/nixpkgs/tree/75ee18766ac52a97df1dc55a11a2d44cb0e68d0e/pkgs/servers/web-apps/codimd
