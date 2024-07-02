From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Tue, 02 Jul 2024 14:43:52 +0000
Message-ID: <220204.rc1662672407@nixpkgs.nixlore.dev>
In-Reply-To: <220204.patch.10af55134640@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.patch.10af55134640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1662672407
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -149,6 +151,17 @@ let
>        "CI_SKIP_TESTS=test-setproctitle,test-tls-cli-max-version-1.3,test-tls-client-auth,test-child-process-exec-env,test-fs-write-stream-eagain,test-tls-sni-option,test-https-foafssl,test-child-process-uid-gid,test-process-euid-egid,test-process-initgroups,test-process-uid-gid,test-process-setgroups"
>      ];
> 
> +    postPatch = lib.optionalString isCrossBitness ''
> +      sed -i "s%@MAYBE_WRAPPER@%'<(PRODUCT_DIR)/v8-qemu-wrapper',%g" node.gyp
> +      sed -i "s%@MAYBE_WRAPPER@%'<(PRODUCT_DIR)/v8-qemu-wrapper',%g" tools/v8_gypfiles/v8.gyp
> +      mkdir -p out/Release
> +      cat > out/Release/v8-qemu-wrapper << "EOF"

Hm, I think a symlink should be enough? IIRC emulator contains additional arguments iff `canExecute`. Is it the case here?
https://github.com/NixOS/nixpkgs/blob/5d49679d00dedf21e4db29218c6ac27edad7855c/lib/systems/default.nix#L285-L295
