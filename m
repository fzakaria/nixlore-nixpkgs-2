From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Thu, 31 Mar 2022 17:09:01 +0000
Message-ID: <109571.c1084867445@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#issuecomment-1084867445
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggreif: you can cherry-pick this commit on top of this PR: https://github.com/NixOS/nixpkgs/commit/60e1a92b7921db74fc30eebd3ca64a2d01c38ac6

Instead of disabling tests, I expose an environment variable to specify where the V8 archive is, so that `rusty_v8` dependency of `wasmtime` can skip downloading the static library, what breaks hermetism during build. Instead, it uses the provided path.
