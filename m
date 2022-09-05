From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {jam,ftjam}: fix cross-compiling and refactor
Date: Mon, 05 Sep 2022 04:50:01 +0000
Message-ID: <189487.c1236537335@nixpkgs.nixlore.dev>
In-Reply-To: <189487@nixpkgs.nixlore.dev>
References: <189487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189487#issuecomment-1236537335
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the prompt review, @AndersonTorres! Much appreciated. :)

This one threw me for a loop at first because, like compilers, it has a two-phase build process where you have to bootstrap an initial binary and then use it to rebuild for your target. I didn't understand why I didn't have to do anything to seemingly make that work when the upstream source code didn't provide any indication it knew about cross compiling. It turned out that I had a bunch of `boot.binfmt.emulatedSystems` defined that I had forgotten about, and so it was just executing the foreign architecture for me. It's almost a purity issue, but not really, because it's still deterministic... it's more like an implicit `depsBuildBuild` dependency almost?

So I just pushed an extra commit to fix that, and I also wonder if it's something that should be more widely understood... I don't think it's possible to turn off binfmt_misc entries inside a namespace, but maybe at least there should be some warning that it's being used to execute a program inside a builder?

Anyway, I'm digressing a bit and this should be ready to go now across the board.
