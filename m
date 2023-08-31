From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.datasets: 2.12.0 -> 2.14.4
Date: Thu, 31 Aug 2023 01:01:26 +0000
Message-ID: <252434.c1700140913@nixpkgs.nixlore.dev>
In-Reply-To: <252434@nixpkgs.nixlore.dev>
References: <252434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252434#issuecomment-1700140913
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252434` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  64 packages marked as broken and skipped:

- libretranslate
- libretranslate.dist
- pentestgpt
- pentestgpt.dist
- python310Packages.argos-translate-files
- python310Packages.argos-translate-files.dist
- python310Packages.argostranslate
- python310Packages.argostranslate.dist
- python310Packages.cleanlab
- python310Packages.cleanlab.dist
- python310Packages.ctranslate2
- python310Packages.ctranslate2.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.gradio
- python310Packages.gradio.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.libretranslate
- python310Packages.libretranslate.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python310Packages.translatehtml
- python310Packages.translatehtml.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  2 packages failed to build:

- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist

  58 packages built:

- khoj
- khoj.dist
- openai-whisper (python310Packages.openai-whisper)
- openai-whisper.dist (python310Packages.openai-whisper.dist)
- python310Packages.accelerate
- python310Packages.accelerate.dist
- python310Packages.anthropic
- python310Packages.anthropic.dist
- python310Packages.datasets
- python310Packages.datasets.dist
- python310Packages.evaluate
- python310Packages.evaluate.dist
- python310Packages.manifest-ml
- python310Packages.manifest-ml.dist
- python310Packages.minichain
- python310Packages.minichain.dist
- python310Packages.optimum
- python310Packages.optimum.dist
- python310Packages.peft
- python310Packages.peft.dist
- python310Packages.sentence-transformers
- python310Packages.sentence-transformers.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.stanza
- python310Packages.stanza.dist
- python310Packages.tokenizers
- python310Packages.tokenizers.dist
- python310Packages.transformers
- python310Packages.transformers.dist
- python310Packages.txtai
- python310Packages.txtai.dist
- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.anthropic
- python311Packages.anthropic.dist
- python311Packages.datasets
- python311Packages.datasets.dist
- python311Packages.evaluate
- python311Packages.evaluate.dist
- python311Packages.optimum
- python311Packages.optimum.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.tokenizers
- python311Packages.tokenizers.dist
- python311Packages.transformers
- python311Packages.transformers.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python311Packages.unstructured-inference
- python311Packages.unstructured-inference.dist

Error Log
```
=================================== FAILURES ===================================
_________________________________ test_timing __________________________________

    def test_timing() -> None:
        """Test timing client."""
        client_connection1 = ClientConnection(client_name="dummy")
        client_connection2 = ClientConnection(client_name="dummy")
        connection_pool = ClientConnectionPool([client_connection1, client_connection2])

        connection_pool.get_next_client()
        assert connection_pool.current_client_id == 0
        connection_pool.start_timer()
        time.sleep(2)
        connection_pool.end_timer()

        connection_pool.get_next_client()
        assert connection_pool.current_client_id == 1
        connection_pool.start_timer()
        time.sleep(1)
        connection_pool.end_timer()

        timing = connection_pool.client_pool_metrics
>       assert timing[0].end - timing[0].start > 1.9
E       assert (1693443553.5125499 - 1693443552.6080077) > 1.9
E        +  where 1693443553.5125499 = Timing(start=1693443552.6080077, end=1693443553.5125499).end
E        +  and   1693443552.6080077 = Timing(start=1693443552.6080077, end=1693443553.5125499).start

tests/test_client_pool.py:62: AssertionError
```
