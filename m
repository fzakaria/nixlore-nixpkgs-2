From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Wed, 18 Oct 2023 21:45:58 +0000
Message-ID: <257760.c1769370467@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1769370467
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Anyone able to give the CUDA version a shot?

    $ nix run 'nixpkgs#nixpkgs-review' -- pr 257760 --extra-nixpkgs-config '{ cudaSupport = true; }'
    2 packages built:
    llama-cpp ollama

I can confirm this works and is GPU-accelerated: :rocket: 

```
$ nixpkgs-review/pr-257760-5/results/ollama/bin/ollama serve
(snip)
llama.go:255: 23601 MiB VRAM available, loading up to 176 GPU layers
(snip)
llm_load_tensors: using CUDA for GPU acceleration

$ nixpkgs-review/pr-257760-5/results/ollama/bin/ollama run mistral-openorca 'write napoleon key life event dates as a JSON list'
[  
  {
    "event": "Birth",
    "date": "15 August 1769"
  },
  {
    "event": "Education",
    "date": "1780-1784"
  },
  {
    "event": "Military career",
    "date": "1785-1799"
  },
    {
    "event": "Consul of France in Egypt",
    "date": "1798-1801"
  },
  {
    "event": "Emperor of the French",
    "date": "1804-1814; 1815"
  },
  {
    "event": "Battle of Austerlitz",
    "date": "2 December 1805"
  },
  {
    "event": "Battle of Jena-Auerstedt",
    "date": "14 October 1806"
  },
  {
    "event": "Exile to Elba",
    "date": "11 April 1814"
  },
  {
    "event": "Return from Elba and defeat at Waterloo",
    "date": "20 March 1815; 18 June 1815"
  },
  {
    "event": "Death",
    "date": "5 May 1821"
  }
]
```
