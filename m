From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.fairseq: init at 0.12.3
Date: Tue, 11 Jul 2023 00:43:57 +0000
Message-ID: <242398.rc1259041310@nixpkgs.nixlore.dev>
In-Reply-To: <242398.patch.5da0087d8162@nixpkgs.nixlore.dev>
References: <242398@nixpkgs.nixlore.dev> <242398.patch.5da0087d8162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242398#discussion_r1259041310
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  disabledTestPaths = [
> +    # FIXME: these megatron tests import the optional nvidia apex package
> +    "fairseq/model_parallel/megatron/mpu/tests/test_cross_entropy.py"
> +    "fairseq/model_parallel/megatron/mpu/tests/test_data.py"
> +    "fairseq/model_parallel/megatron/mpu/tests/test_initialize.py"
> +    "fairseq/model_parallel/megatron/mpu/tests/test_layers.py"
> +    "fairseq/model_parallel/megatron/mpu/tests/test_random.py"
> +  ];

```suggestion
  disabledTests = [
    # this test requires xformers
    "test_xformers_single_forward_parity"
    # this test requires iopath
    "test_file_io_async"
    # these tests require network access
    "test_s2s_transformer_checkpoint"
    "test_librispeech_s2t_transformer_s_checkpoint"
    "test_s2s_transformer_checkpoint"
    "test_waitk_checkpoint"
    "test_sotasty_es_en_600m_checkpoint"
    "test_librispeech_s2t_conformer_s_checkpoint"
  ];
```
