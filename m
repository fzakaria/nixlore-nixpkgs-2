From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Sun, 15 Oct 2023 20:41:28 +0000
Message-ID: <243432.c1763498822@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1763498822
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `@bufbuild/*` packages come pre-built from the npm registry. Looking in to the tgz it does already come with cjs builds, esm builds, and type stubs. As for why typescript isn't finding those though... I'm not sure

> It does require that the build script is run for all the workspace packages, not just for protoc-gen-es.

Ah, we don't have a way currently to run multiple build scripts if multiple are needed. I'd need to dive in to be sure, but shouldn't it be running those during `npm rebuild` if they are deps of the workspace package?
