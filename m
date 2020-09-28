From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.csexp: fix minimum OCaml version
Date: Mon, 28 Sep 2020 16:52:38 +0000
Message-ID: <98957.c700156019@nixpkgs.nixlore.dev>
In-Reply-To: <98957@nixpkgs.nixlore.dev>
References: <98957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98957#issuecomment-700156019
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not having done a more thorough test on this. I thought the OCaml 4.08 requirement was just about Dune 1 vs Dune 2. I now realize there is also the [issue](https://github.com/janestreet/result/issues/8) of  `result` package not playing well with the `Result` module that was added to the standard library in 4.08 (and the `postPatch` added here as a workaround) . I'll update `result` to 1.5 (which is compatible for OCaml >= 4.08) and remove the `postPatch` step here.
