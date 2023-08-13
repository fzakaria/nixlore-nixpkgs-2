From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] More efficient `formats.toml` using Rust and execline
Date: Sun, 13 Aug 2023 17:44:14 +0000
Message-ID: <248945.c1676422206@nixpkgs.nixlore.dev>
In-Reply-To: <248945@nixpkgs.nixlore.dev>
References: <248945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248945#issuecomment-1676422206
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PoC. It costs ~30.0+-4.5ms for me. I think my slow experience is mostly because of heavy generic stdenv scripts.

Though, your replacement [`json2toml` project](https://github.com/voidei/json2toml) does not seem to be production ready after a quick glance of code. And just the patch is longer than [my 11LoC toml2json impl](https://github.com/oxalica/nocargo/blob/43c6f9e71372283285c11eaaa79905570a65f1cc/toml2json/src/main.rs), which can be json2toml by tweaking two lines. Inlining the builder logic into Rust source code may also be simpler than introducing `execline`. The downside is it would be maintained by nixpkgs maintainers.
