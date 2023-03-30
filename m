From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 16:14:02 +0000
Message-ID: <223664.c1490571885@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490571885
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `jax` is still failing, I think because of `cudatoolkit.cc`. Honestly, we ought to unf#ck it already. We need to package `openxla`, and we need to force jaxlib's `bazel` to use our packaged version instead of one from WORKSPACE, by any means necessary. Like, `cudatoolkit_cc_joined` to work around bazel accessing `/usr/bin/ar`? Seriously?

I'm sorry, it's been emotional
