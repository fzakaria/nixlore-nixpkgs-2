From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: init at unstable-2023-04-06
Date: Fri, 07 Apr 2023 03:35:50 +0000
Message-ID: <225058.c1499897107@nixpkgs.nixlore.dev>
In-Reply-To: <225058@nixpkgs.nixlore.dev>
References: <225058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225058#issuecomment-1499897107
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me. Here's a possible way to reproduce:

* Grab `llama7b-4bit.pt` files from [here](https://huggingface.co/maderix/llama-65b-4bit/tree/main)
* Grab `tokenizer.model` from [here](https://huggingface.co/nyanko7/LLaMA-7B/tree/main)
* `result/bin/convert-gptq-to-ggml llama7b-4bit.pt tokenizer.model 7b-4bit.bin`
* Apply [this fix](https://github.com/ggerganov/llama.cpp/pull/770/files) by hand
* `result/bin/llama-cpp -m 7b-4bit.bin -p "With just 10 simple steps, anybody can build a website:" -n 512`

It would be nice to grab a commit which doesn't need the magic numbers to be patched, but there might not be a better candidate.
