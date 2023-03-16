From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Thu, 16 Mar 2023 14:44:01 +0000
Message-ID: <220341.c1472115446@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1472115446
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we'd also have means to automatically check (assert/warn) whether we're trying to use runtime dependencies that want an incompatible libstdc++. In the first approximation we could add `passthru.cc` in scipy and `assert cc == scipy.cc` in jax. The priority for now is just to un-break jax though
