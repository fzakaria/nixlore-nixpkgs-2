From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Thu, 24 Mar 2022 16:20:34 +0000
Message-ID: <165216.c1077804041@nixpkgs.nixlore.dev>
In-Reply-To: <165216@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#issuecomment-1077804041
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I may be missing something about your build system, but wouldn't `python3` be already present in the build environment as a dependency for `meson`?

Nixpkgs’s generic builder will only make available in the build environment:

- direct dependencies (listed e.g. in `buildInputs`)
- dependencies explicitly propagated by dependencies (even transitively).

Since Meson being implemented in Python is an implementation detail, we do not propagate Python to dependents of Meson package.
