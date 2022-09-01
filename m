From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Thu, 01 Sep 2022 01:38:07 +0000
Message-ID: <188322.c1233632079@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1233632079
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to try with arm64e replaced, I figured it would be the next step, but I was worried about potential breakage. I don't use the scripting extension so I'll need to take the time to disable SIP to test.

> After looking around Apples frameworks we found the `Kernel` package from `apple_sdk_11` does indeed include the `ptrauth.h` header. But adding that framework to `buildInputs` didn't seem to help the situation, as it still wouldn't find the header.

From what I understand arm64's pointer authentication support (and subsequently that ptrauth.h header) is actually baked into LLVM itself. Nix's xcodebuild wrapper is also using Nix's clang, which won't have this support baked in because [it hasn't been upstreamed yet.](https://reviews.llvm.org/D112941) I believe Apple's LLVM builds have it, though. The patch on the discourse thread straight up adds `/usr/bin` to PATH to use Xcode's clang, which is obviously not what we want.
