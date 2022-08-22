From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocaml-vdom: init at 0.2
Date: Mon, 22 Aug 2022 09:41:29 +0000
Message-ID: <187622.c1222109264@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622#issuecomment-1222109264
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that `ojs` should be listed in `propagatedBuildInputs`.

I think I understand your point now. The project that I was using to test these build derivations is littered with explicit dependencies on the "base" libraries - `js_of_ocaml-compiler`, `gen_js_api`, etc.

As soon as I tried using this `ocaml-vdom` derivation standalone (https://github.com/jayesh-bhoot/ocaml-vdom-nix-derivation-demo), I got `Error: Library "ojs" not found` and later `Error: Program js_of_ocaml not found in the tree or in PATH`.

Only after I set these two derivations as `propagatedBuildInput` in this ocaml-vdom derivation did the project compile.
