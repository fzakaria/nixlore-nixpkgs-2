From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Tue, 28 May 2024 07:16:58 +0000
Message-ID: <191698.c2134508385@nixpkgs.nixlore.dev>
In-Reply-To: <191698@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#issuecomment-2134508385
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if the change of `<pkg>.override` interfaces caused by moving `clang-tools` into `llvmPakcages` would also be considered backward-incompatible.

oh, good point! here, let's ask:

---

@wegank This PR changes some top-level attrs to be aliases and changes some package attributes such that existing `clang-tools_<ver>.override { ... }` invocations may break (now takes `clang`, `libcxxClang` instead of `llvmPackages`). We're wondering if this is okay to backport to 24.05 or if this is considered a breaking change.
