From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasm-pack attempts to build or download and run executables.
Date: Fri, 08 Apr 2022 15:21:34 +0000
Message-ID: <156890.c1092998231@nixpkgs.nixlore.dev>
In-Reply-To: <156890@nixpkgs.nixlore.dev>
References: <156890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156890#issuecomment-1092998231
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem was that the version of wasm-bindgen-cli that was already installed on your system was outdated. That's what happened with me, I was able to tell by running wasm-pack with `RUST_LOG=info`.

A solution would be to make `wasm-pack` depend on `wasm-bindgen-cli` (as long as the latter is not outdated)
