From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Mon, 13 Nov 2023 05:34:48 +0000
Message-ID: <93327.c1807504872@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-1807504872
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have found a "native" solution to the problem of installing old versions (at least for my own use case). In summary, to install an old package with nix,
- locate a **cached** old version of the package on hydra: https://hydra.nixos.org
- install the cached **closure** via `nix profile install`
  or [`builtins.fetchClosure`](https://nixos.org/manual/nix/stable/language/builtins#builtins-fetchClosure)

A detailed write-up is here: https://github.com/bryango/cheznix/blob/master/doc/cached-versions.md
