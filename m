From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 17:40:55 +0000
Message-ID: <223664.c1490684260@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490684260
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As such, cc.cc.lib is so deep, I wouldn't expect anyone to touch it, and I wouldn't expect anyone to assume that it have any particular semantics... What could potentially be a problem is that there's a certain amount of advice on matrix and elsewhere, that suggests to just use stdenv.cc.cc.lib whenever something (usually a binary python package) complains about libstdc++

Indeed, I have previously been a follower of such advice :) I like the idea of preemptively avoiding footguns entirely, but perhaps doing so is excessively onerous

> Well, jax is still failing, I think because of cudatoolkit.cc. Honestly, we ought to unf#ck it already. We need to package openxla, and we need to force jaxlib's bazel to use our packaged version instead of one from WORKSPACE, by any means necessary. Like, cudatoolkit_cc_joined to work around bazel accessing /usr/bin/ar? Seriously?

I love the idea of this change, but I don't think I can support merging something that breaks JAX since it is so central to the CUDA/ML package ecosystem. What do you think would be required to unf#ck jax?

Also, perhaps we should target staging for a change this far-reaching? Wdyt?
