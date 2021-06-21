From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Mon, 21 Jun 2021 05:08:09 +0000
Message-ID: <126703.c864731879@nixpkgs.nixlore.dev>
In-Reply-To: <126703@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#issuecomment-864731879
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper for Frama-C sets the `OCAMLPATH` environment variable. Its content is explicitly written in the derivation, without relying on `buildInputs` or propagation or whatever. You have to add `stdlib-shims` there: https://github.com/NixOS/nixpkgs/blob/ad219bb3619ad7a7935b2cc1b1bf9bd4f2d28689/pkgs/development/tools/analysis/frama-c/default.nix#L17

I agree that it does not seem right. But this PR is not the right place to discuss how to fix the packaging of Frama-C.
