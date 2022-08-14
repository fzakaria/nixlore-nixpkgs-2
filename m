From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: fix cross compilation, cleanup checkPhase
Date: Sun, 14 Aug 2022 04:51:35 +0000
Message-ID: <186559.c1214285015@nixpkgs.nixlore.dev>
In-Reply-To: <186559@nixpkgs.nixlore.dev>
References: <186559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186559#issuecomment-1214285015
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's broken is actually the notion of `checkInputs`, for now `checkInputs` are added to `nativeBuildInputs`, but `gtest` should be in `buildInputs`, anyway as there's no reference to `gtest` in the final output, there would be no `gtest` in the closure, adding `gtest` to `buildInputs` would do no harm. And I ran several native builds, the tests all passed.
