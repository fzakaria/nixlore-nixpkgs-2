From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supertag fails to compile
Date: Sat, 25 Sep 2021 00:45:19 +0000
Message-ID: <139249.c926983759@nixpkgs.nixlore.dev>
In-Reply-To: <139249@nixpkgs.nixlore.dev>
References: <139249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139249#issuecomment-926983759
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is due to supertag using an old version of lexical-core which is incompatible with new versions of rust, which is fixed upstream in rust-lexical [here](https://github.com/Alexhuszagh/rust-lexical/pull/56), but supertag hasn't updated its dependencies and made a new release yet
A easy fix would be to patch its Cargo.lock to use a newer version of lexical-core
[hydra failure](https://hydra.nixos.org/build/154309677/nixlog/1) if anyone is interested
