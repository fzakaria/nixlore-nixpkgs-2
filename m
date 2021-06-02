From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 15:05:47 +0000
Message-ID: <125184.c853106673@nixpkgs.nixlore.dev>
In-Reply-To: <125184@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#issuecomment-853106673
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exception handling is certainly more generic than just in Hydra, e.g. `nix-env -qa` does it as well.  `throw` and failed `assert` make the package to be skipped , and we use these also for `meta.broken`, `meta.platforms`.  You get a hard error on `builtins.abort` or various language errors (e.g. accessing nonexistent attribute without `or` fallback).
