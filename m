From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: resolve duplicate env vars
Date: Thu, 25 Mar 2021 20:36:28 +0000
Message-ID: <117603.c807440143@nixpkgs.nixlore.dev>
In-Reply-To: <117603@nixpkgs.nixlore.dev>
References: <117603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117603#issuecomment-807440143
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly touched upon that in the PR description, but I don't think a test case is doable here. This behavior is only triggered when running images on Kubernetes and not Docker, so I don't see how the NixOS Docker-based tests can help here. 

Here's what happens when you load an image with duplicate `config.Env` variables:
- On Docker, the last value will always be selected when duplicate variable names are listed in `config.Env`.
- On Kubernetes, the image config is loaded and Kubernetes computes the full set of environment variables it wants to inject in the running container. When duplicate variable names appear in `config.Env`, it selected the first occurrence in my tests. So even if you run on top of Docker, Kubernetes overrides the default environment variables that Docker would have computed.

I don't know if the OCI image spec is clear on how duplicate `config.Env` keys should be handled, but I wouldn't be surprised if it was left as undefined behavior. This patch resolves the ambiguity in the image config directly, preserving the intended outcome where the last value wins if there are duplicates (i.e. you override an env var from base image).

As we [already have tests](https://github.com/NixOS/nixpkgs/blob/aae8588182913549435332d0ac120e18d7afdab5/pkgs/build-support/docker/examples.nix#L283-L294) checking that env var inheritance works as intended, I think it is enough to confirm that this patch did not break them.

What do you think?
