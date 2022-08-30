From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabai: 3.3.10 -> 4.0.2
Date: Tue, 30 Aug 2022 15:01:55 +0000
Message-ID: <188781.c1231792236@nixpkgs.nixlore.dev>
In-Reply-To: <188781@nixpkgs.nixlore.dev>
References: <188781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188781#issuecomment-1231792236
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if having a Nix derivation with an x86 source build and an ARM binary is frowned upon or not, but if it isn't it's probably the only way to go unless aarch64-darwin is to remain marked as broken. From what I could see, the scripting extension code imports ptrauth.h, which while present in Apple's LLVM, [hasn't yet been upstreamed](https://reviews.llvm.org/D112941) (and I was under the impression that nixpkgs doesn't package Apple's LLVM at all).

EDIT: ignore the latter point - the earlier pull request uses xcodebuild to get around this issue.
