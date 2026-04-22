From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clarifying edits to cross-compilation docs
Date: Wed, 22 Apr 2026 18:25:55 +0000
Message-ID: <127115.rc3126084113@nixpkgs.nixlore.dev>
In-Reply-To: <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
References: <127115@nixpkgs.nixlore.dev> <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127115#discussion_r3126084113
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -131,6 +135,29 @@ software floating point emulation.  `libgcc` would be a "target→ *" dependency
> [...]
> +stdenv.mkDerivation {
> +  # ...
> +  doCheck = stdenv.hostPlatform.emulatorAvailable buildPackages;
> +  checkPhase = ''
> +    ${stdenv.hostPlatform.emulator buildPackages} ./my-binary --self-test
> +  '';
> +}
> +```

I haven't tested this, but at least it is well written, and it looks like an excellent addition to our docs. Do you think we could write instructions here for how one can run and emulator outside of the Nix sandbox? It'd also help verify the claims here.
