From: "penguincoder" <penguincoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Fri, 15 Sep 2023 15:24:06 +0000
Message-ID: <245185.c1721460075@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1721460075
X-GitHub-Login: penguincoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Thanks for doing some great digging here.

I have recently run into this error, and it was baffling me a bit, so I think it would be helpful to document the major pieces of evidence if it helps solve the problem.

* I'm using this on mac
* I don't have a `system` profile
* I have a `default` and `per-user/$(whoami)` profile
* I am not (yet) using `nix-darwin` (I'm new, I'll get there)
* I _do_ have `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt`
* `$NIX_SSL_CERT_FILE` is set to `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt`
* I _do *not*_ have `/etc/ssl/certs/ca-certificates.crt`
* I was using `node2nix` to generate a derivation for a private project
* `git` could download from `https://registry.npmjs.org`
* `git` failed with a similar issue when faced with `https://github.com` source
* adding `pkgs.cacert` to the derivation that ran `node2nix` seems to resolve the issue

I'm not sure why `registry.npmjs.org` worked when `github.com` did not, but anyone else runs into this issue, try adding `cacert` to the `nativeBuildInputs` in the derivation.
