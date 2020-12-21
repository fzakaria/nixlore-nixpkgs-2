From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: fix wrapper tests and building for darwin on staging-next
Date: Mon, 21 Dec 2020 20:23:28 +0000
Message-ID: <107336.c749179082@nixpkgs.nixlore.dev>
In-Reply-To: <107336@nixpkgs.nixlore.dev>
References: <107336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107336#issuecomment-749179082
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Polluting the wrappers with this type of logic doesn't seem ideal. Allowing this to be set in the environment and inheriting that from the stdenv seems like a nicer approach. Some similar things are done like that here.
> 
> https://github.com/NixOS/nixpkgs/blob/8946ff8d71313fbe9634e242149f1e3fb6aa824b/pkgs/stdenv/darwin/default.nix#L36-L38

I strongly agree, that is why I opened it as a draft. What do you think is the correct approach here, setting `NIX_DYNAMIC_LINKER` to `darwin` and checking for that? Or do we need another variable for clarity?

Edit: pushed a fixup commit which implements the special handling for `darwin` in `NIX_DYNAMIC_LINKER`.
