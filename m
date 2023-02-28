From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Tue, 28 Feb 2023 12:47:15 +0000
Message-ID: <207766.rc1120010835@nixpkgs.nixlore.dev>
In-Reply-To: <207766.rc1117962511@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev> <207766.rc1117962511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#discussion_r1120010835
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
> @@ -1,171 +1,96 @@
> [...]
> +      cd src/electron
> +      export HOME=$NIX_BUILD_TOP/fake_home
> +      yarn config --offline set yarn-offline-mirror $yarnOfflineCache
> +      fixup_yarn_lock yarn.lock
> +      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
> +    )
> +
> +    (

The build does abort if a patch can not be applied

```
patching src/third_party/squirrel.mac/vendor/Mantle
patching src/third_party/squirrel.mac/vendor/ReactiveObjC
patching src/third_party/angle
patching src/third_party/boringssl/src
patching src
error: src/content/test/data/accessibility/mac/selection/selectall-textarea-expected.txt: No such file or directory
/nix/store/yc6qxp5g68aly1k237dr3hkkm2rsdfba-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/02nk6grlxz1gv6dcrrp02bkyhd4hvfm4-electron-unwrapped-22.3.1.drv' failed with exit code 1;
