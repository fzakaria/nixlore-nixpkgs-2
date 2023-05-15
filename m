From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 07:22:43 +0000
Message-ID: <231960.c1547322174@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1547322174
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lld` cares about the order in which flags are passed?  Other than the obvious later-flags-override-earlier flags?  Why?  That sounds crazy.

[Also](https://github.com/llvm/llvm-project/blob/794b58b467de9989fa68b7d23792512e2d338e7c/lld/tools/lld/lld.cpp#L23-L24),

![lld-warning](https://github.com/NixOS/nixpkgs/assets/54836058/f60b837d-7b70-40e9-adb0-32b32d7633e3)

Does not inspire confidence.  I don't think LLVM wants us to be adding new uses of this.  If they did, they would fix the wacky flag-ordering constraint.
