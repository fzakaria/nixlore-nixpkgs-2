From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.imagededup: init at 0.3.2
Date: Sun, 23 Jul 2023 18:32:38 +0000
Message-ID: <242522.rc1271540902@nixpkgs.nixlore.dev>
In-Reply-To: <242522.patch.a1c61ad97b37@nixpkgs.nixlore.dev>
References: <242522@nixpkgs.nixlore.dev> <242522.patch.a1c61ad97b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242522#discussion_r1271540902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    # checks fail with: error: [Errno 13] Permission denied: '/homeless-shelter'
> +    export HOME=$TMPDIR
> +
> +    # checks with CNN are preloaded to avoid downloads in check-phase
> +    mkdir -p /build/.cache/torch/hub/checkpoints/
> +    ln -s ${MobileNetV3} /build/.cache/torch/hub/checkpoints/mobilenet_v3_small-047dcff4.pth
> +    ln -s ${ViT} /build/.cache/torch/hub/checkpoints/vit_b_16_swag-9ac1b537.pth
> +    ln -s ${EfficientNet} /build/.cache/torch/hub/checkpoints/efficientnet_b4_rwightman-7eb33cd5.pth

```suggestion
    ln -s ${MobileNetV3} $HOME/.cache/torch/hub/checkpoints/mobilenet_v3_small-047dcff4.pth
    ln -s ${ViT} $HOME/.cache/torch/hub/checkpoints/vit_b_16_swag-9ac1b537.pth
    ln -s ${EfficientNet} $HOME/.cache/torch/hub/checkpoints/efficientnet_b4_rwightman-7eb33cd5.pth
```
those hashes could be different with the next update, right?
