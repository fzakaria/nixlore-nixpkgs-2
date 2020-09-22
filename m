From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Tue, 22 Sep 2020 02:56:50 +0000
Message-ID: <97781.rc492449413@nixpkgs.nixlore.dev>
In-Reply-To: <97781.r493099235@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev> <97781.r493099235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#discussion_r492449413
X-GitHub-Login: ceedubs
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

I don't think that you need to add separate `package.json` and `yarn.lock` files to this repo. They are both included in the `markdown-preview.nvim` repo. I think that you just need to do something like:

```
packageJSON = src + "/package.json";
yarnLock = src + "/package.json";
```

And since the `yarn.lock` should ensure stable results, you shouldn't need to check in a `yarn.nix` with this PR; `yarn2nix` should be able to generate one itself.

At least this is my understanding. I could definitely be wrong.
