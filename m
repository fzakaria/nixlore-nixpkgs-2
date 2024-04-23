From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Tue, 23 Apr 2024 16:32:47 +0000
Message-ID: <191698.c2072881609@nixpkgs.nixlore.dev>
In-Reply-To: <191698@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#issuecomment-2072881609
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm splitting this PR to preserve only the `clang-tools`'s movig to `llvmPackages` part. This is a backward-incompatible change, and I hope it could go into Nixpkgs 24.05.

This also allows me to re-think if `clang-tools-python` is the suitable way to provide `git-clang-format`. I just noticed the existence of `clang-analyzer`, which provides `scan-build` and `scan-view`. After removing `scan-view` from `clang-tools-python`, all it provides will be `git-clang-format`. This probably means reverting #191801, adjusting the `$python`-related part of #24014, and adding `llvmPackages.git-clang-format`. Let's do those in another PR.
