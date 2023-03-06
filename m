From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Mon, 06 Mar 2023 02:11:33 +0000
Message-ID: <219778.c1455322438@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1455322438
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few TODOs before this can be merged:
- [x] jaxlib is currently failing to build on x86_64-linux due to https://github.com/google/jax/issues/14795.
- [x] We'll need the `fetchAttrs` hashes for platforms that I do not have access to: https://github.com/NixOS/nixpkgs/pull/219778/files#diff-8906f9e778af6b3dc2ab4057b61c97ee82f0f35b3d02f49a5beabb4de4d64c23R252-R253. @divanorama previously updated these hashes, but I only have access to x86_64-linux and aarch64-darwin machines. I'm leaning towards (temporarily?) dropping support for the other platforms since I have no way of testing/building on them as a maintainer. @uri-canva IIRC you previously worked on the x86_64-darwin builds. Do you still rely on these builds? Would you be able to test builds on that platform? *Update:* I went ahead and removed support for failing platforms.
