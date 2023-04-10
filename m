From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-whisper: 20230124 -> 20230314
Date: Mon, 10 Apr 2023 10:11:33 +0000
Message-ID: <225507.c1501642333@nixpkgs.nixlore.dev>
In-Reply-To: <225507@nixpkgs.nixlore.dev>
References: <225507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225507#issuecomment-1501642333
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to make some small changes (I tested my previous PR with unfree packages being allowed).
For CUDA support, whisper now uses triton (same with torch).
That being said: it's an optional dependency, only needed on X86 systems with NVIDIA CUDA GPU's.
By adding a `cudaSupport` option, we only add triton when cudaSupport is enabled -> package still can be build without unfree packages when needed!
