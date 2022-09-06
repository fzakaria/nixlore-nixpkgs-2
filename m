From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Tue, 06 Sep 2022 18:50:13 +0000
Message-ID: <188322.c1238528955@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1238528955
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I understand arm64's pointer authentication support (and subsequently that ptrauth.h header) is actually baked into LLVM itself. Nix's xcodebuild wrapper is also using Nix's clang, which won't have this support baked in because [it hasn't been upstreamed yet.](https://reviews.llvm.org/D112941) I believe Apple's LLVM builds have it, though.

Hmm, that doesn't sound very trivial to fix. We could use a custom LLVM build with that patch but it doesn't really seem worth the effort and added complexity to me.

> The patch on the discourse thread straight up adds /usr/bin to PATH to use Xcode's clang, which is obviously not what we want.

Yeah, those impurities are definitely not something we want in nixpkgs. I switched to the binary release on aarch64-darwin for now, hopefully we can get this fixed in the future. PR should be ready to get merged 👍
