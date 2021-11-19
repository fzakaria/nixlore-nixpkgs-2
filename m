From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: only apply raspberry pi patches to raspberry pi builds
Date: Fri, 19 Nov 2021 21:57:55 +0000
Message-ID: <146634.r811709615@nixpkgs.nixlore.dev>
In-Reply-To: <146634@nixpkgs.nixlore.dev>
References: <146634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146634#pullrequestreview-811709615
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(As briefly stated in the NixOS on ARM matrix room)

The `buildUBoot` interface has poor semantics for being used outside of Nixpkgs safely.

Moving the patches around is not good. We should dogfood patches *entirely*, proving it's consequences-free on all tested platforms, rather than hope it is and only patch one platform.

The solution I would prefer being used is an interface that allows disabling the built-in patch set. Though it might be "too much magic", it could apply the patches only if `src` is `defaultSrc`.
