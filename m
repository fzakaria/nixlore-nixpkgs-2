From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Mon, 07 Mar 2022 23:59:16 +0000
Message-ID: <132617.c1061263965@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-1061263965
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to make sense of these thoughts given that I use `mkMinimalShell` with `nix develop` (I don't really know the internal differences between `nix-shell/nix run/nix develop`. How does that compare to `nix run`?

Roughly:
1) nix run: just run the installable using an absolute path.
2) nix shell: set the PATH to the "bin" of the installable (and from /nix-support/propagated-user-env-packages) and start a sub-shell with "$SHELL" or "bash" using normal /etc/profile or bashrc or zshrc initialization.
3) nix develop: set a ton of variables that would be present during a build. start a sub-shell using a bootstrap rcfile that calls the setupHook for the derivation you are using.
4) nix-shell: various things

`nix run` can simulate the others as it can run some arbitrary script
