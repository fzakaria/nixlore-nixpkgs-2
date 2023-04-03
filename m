From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: add support for -native-compiler yes
Date: Mon, 03 Apr 2023 08:46:11 +0000
Message-ID: <224110.c1493920859@nixpkgs.nixlore.dev>
In-Reply-To: <224110@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110#issuecomment-1493920859
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised. Did you test that the packages actually build with native correctly? I would have expected OCaml to become a propagated dependency when Coq is in native-compiler=yes mode.

I have also some concerns regarding the naming choice for the derivation argument / attributes. People that are not well-informed might think that "native" is something much more basic (e.g., building Coq with `ocamlopt` rather than `ocamlc`) and might miss that it is "just" about enabling / building Coq libraries with the native compiler.

One way to test this PR would be to open a test PR on the coq-nix-toolbox where you add another `genAttrs` to this code to enable native:

https://github.com/coq-community/coq-nix-toolbox/blob/6cde214677d077ee89ca84e56d88226a05f3af57/.nix/fallback-config.nix#L21-L29

(and then you regenerate the nix actions with `genNixActions`, of course after updating the nixpkgs pin as documented in https://github.com/coq-community/coq-nix-toolbox#testing-coqpackages-updates-in-nixpkgs).
