From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Fri, 17 Mar 2023 19:01:39 +0000
Message-ID: <220435.c1474281238@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#issuecomment-1474281238
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is entirely conceivable that `stdenv.buildPlatform.canExecute stdenv.targetPlatform` is used somewhere.

It is used, in two places.  I'm not proposing to change that.

Since Nixpkgs [doesn't allow Canadian cross compilers](https://github.com/NixOS/nixpkgs/blob/00c794a0f46ed3cc32f4700468a2e4f9ba089a90/doc/stdenv/cross-compilation.chapter.md?plain=1#L239) this is a very, very, very unusual and special situation.  It only comes up when you have a non-compiler tool with a `targetPlatform`.  Right now that is `meson` and `gobject-introspection`.



@sternenseemann it seems like you have aesthetic concerns with this PR, so I'll put it back on the shelf until I deal with https://github.com/NixOS/nixpkgs/issues/220457
