From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binaryen: 102 -> 105; emscripten: 3.0.0 -> 3.1.10
Date: Thu, 19 May 2022 17:19:10 +0000
Message-ID: <172741.c1131980424@nixpkgs.nixlore.dev>
In-Reply-To: <172741@nixpkgs.nixlore.dev>
References: <172741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172741#issuecomment-1131980424
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was pretty far off the mark in my previous comment, tracked it down to an emscripten bug - when `emcc` is called from inside `emconfigure` and also needs to populate its cache from scratch, it incorrectly retains the `EMMAKEN_JUST_CONFIGURE` variable while building the cache. This, in conjunction with the `atexit` changes, causes those errors. It looks like a pretty simple fix, I'll link the PR here and we can backport the patch if needed.
