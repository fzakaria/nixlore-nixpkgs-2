From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Mon, 06 Nov 2023 15:59:31 +0000
Message-ID: <257760.c1795210497@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1795210497
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we provide ollameWithNvidia and ollamaWithRocm in all packages like torch does?

I would avoid to create `*withNvidia|Rocm` attributes. A better way to turn on CUDA support is to set `cudaSupport = true` in nixpkgs config, which consistently enables CUDA across nixpkgs (a similar thing will probably be established soon for Rocm). Note, that Hydra would not build CUDA packages anyway since CUDA itself is marked as unfree (i.e. you have to build it locally anyway).
