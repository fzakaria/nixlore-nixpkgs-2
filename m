From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Fri, 14 Jul 2023 10:54:43 +0000
Message-ID: <243432.c1635685907@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1635685907
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed, I've used the wrong `npmDepsHash` for a while. After fixing it I now always get the os error 2 for missing `[...]/_cacache/index-v5` after the "Validating consistency" step, even without adding `mkdir -p $out` before invoking `prefetch-npm-deps`.

The exact place where it fails is in `prefetch-npm-deps` invoked by `@prefetchNpmDeps@ --map-cache` in this line:
https://github.com/NixOS/nixpkgs/blob/e4db1840dcf3c73085ad72a4ef13fbbe788f5a20/pkgs/build-support/node/fetch-npm-deps/src/main.rs#L162
