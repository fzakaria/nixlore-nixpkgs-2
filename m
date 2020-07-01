From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 2.2.1 -> 3.0.1
Date: Wed, 01 Jul 2020 22:34:05 +0000
Message-ID: <91915.rc448650242@nixpkgs.nixlore.dev>
In-Reply-To: <91915.patch.7a983c6c208b@nixpkgs.nixlore.dev>
References: <91915@nixpkgs.nixlore.dev> <91915.patch.7a983c6c208b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91915#discussion_r448650242
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -1,41 +1,76 @@
> [...]
> +       not test_hf_api and \
> +       not test_pretokenized_tokenizers and \
> +       not test_tokenizer_equivalence_en_de and \
> +       not test_tokenizer_from_model_type and \
> +       not test_tokenizer_from_model_type and \
> +       not test_tokenizer_from_pretrained and \
> +       not test_tokenizer_identifier_with_correct_config"
>    '';

Replace with (using ``pytestCheckHook``):
```
preCheck = "export HOME=$TMPDIR";
disabledTests = [
  "test_all_tokenizers"
  "test_batch_encoding_is_fast"
  ...
];
