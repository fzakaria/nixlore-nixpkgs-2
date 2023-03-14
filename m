From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch: passthru cudaCapabilities only when cudaSupport is true
Date: Tue, 14 Mar 2023 06:48:41 +0000
Message-ID: <220609.c1467465471@nixpkgs.nixlore.dev>
In-Reply-To: <220609@nixpkgs.nixlore.dev>
References: <220609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220609#issuecomment-1467465471
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a precedent for warnings in unused `passthru`:

```bash
❯ ag 'passthru.*lib.warn'
pkgs/stdenv/generic/default.nix
175:      passthru.tests = lib.warn "Use `stdenv.tests` instead. `passthru` is a `mkDerivation` detail." stdenv.tests;
```

Let's just add a warning that we'll drop the attribute in the next release
