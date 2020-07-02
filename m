From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 15:12:15 +0000
Message-ID: <91342.rc449073035@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc448949443@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc448949443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r449073035
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  postUnpack = ''
> +    # Add data files for tests, otherwise tests attempt network access.
> +    mkdir $sourceRoot/tests/data
> +    ln -s ${robertaVocab} $sourceRoot/tests/data/roberta-base-vocab.json
> +    ln -s ${robertaMerges} $sourceRoot/tests/data/roberta-base-merges.txt
> +    ln -s ${bertVocab} $sourceRoot/tests/data/bert-base-uncased-vocab.txt
> +    ln -s ${openaiVocab} $sourceRoot/tests/data/openai-gpt-vocab.json
> +    ln -s ${openaiMerges} $sourceRoot/tests/data/openai-gpt-merges.txt

I'll take the challenge :wink:. Even more compact without a variable. I guess we could do even better by looping over a list, but for 5 files I like this local minimum.
