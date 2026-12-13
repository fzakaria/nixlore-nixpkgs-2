From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper,bintools-wrapper: quote response files correctly
Date: Sun, 13 Dec 2026 23:31:34 +0000
Message-ID: <598900.c7682634177@nixpkgs.nixlore.dev>
In-Reply-To: <598900@nixpkgs.nixlore.dev>
References: <598900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598900#issuecomment-7682634177
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213233134.dq255pHFaaeAjUf7taM8SgBtxQPUs9e0aPrI_88TIEA@z>

> I guess a link to LLVM parser implementation would be helpful. I can double-check the sources later myself 🫠

The code is all over the place, but eventually the `ExpansionContext::expandResponseFile()` function is called...

https://github.com/llvm/llvm-project/blob/55812af9cebb0995d501277464c04e7f5c7dd76e/llvm/lib/Support/CommandLine.cpp#L1162

...which tokenizes the file with `Tokenizer::run()`...

https://github.com/llvm/llvm-project/blob/cafc56ea93bae9ea41e9f156e6dd88e4ade5860e/llvm/tools/llvm-rc/ResourceScriptToken.cpp#L168

...which only recognizes strings of the form `"..."`, `L"..."`, and `l"..."`

https://github.com/llvm/llvm-project/blob/cafc56ea93bae9ea41e9f156e6dd88e4ade5860e/llvm/tools/llvm-rc/ResourceScriptToken.cpp#L331
