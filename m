From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Wed, 03 Aug 2022 15:18:28 +0000
Message-ID: <183051.c1204093314@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1204093314
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: I'm stuck trying to get this to build on x86_64 darwin, getting errors like the following:
```
external/org_tensorflow/tensorflow/stream_executor/allocator_stats.h:45:3: error: no template named 'optional' in namespace 'std'; did you mean 'absl::optional'?
```

I'm less familiar with darwin, but it seems like this might be an issue with nixpkgs using an unsupported darwin SDK version for x86_64. Since [v0.3.14](https://github.com/google/jax/commit/7f7358cb5807acdf679c3cb692bb0fb621dd2a52), jax has bumped `macos_minimum_os` to 10.14, but as far as I can tell nixpkgs currently only supports 10.12 for x86_64 (relevant issue: https://github.com/NixOS/nixpkgs/issues/101229).

For now I'm going to mark this broken on darwin since I haven't been able to figure out a workaround.
