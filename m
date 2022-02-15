From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 22:01:27 +0000
Message-ID: <156808.c1040839774@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1040839774
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any package that depends on a package that depends on a package that ... that uses jax needs to have jaxlib in its buildInputs.

Right now I think the split is actually closer to 50 / 50: 4 packages (`chex`, `dm-haiku`, `jmp`, `treeo`) *don't* have `jaxlib` dependency in their requirements (and, correspondingly, don't need it in `buildInputs`) while 5 packages (`elegy`, `flax`, `objax`, `optax`, `treex`) do. Out of these 5, I believe exactly zero actually *need* that dependency at build time => the case can be made for raising the corresponding issues with the upstream to remove this dependency.
