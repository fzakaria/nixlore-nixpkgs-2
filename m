From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: embree fails to build on macOS
Date: Tue, 29 Sep 2020 06:24:40 +0000
Message-ID: <99049.c700477675@nixpkgs.nixlore.dev>
In-Reply-To: <99049@nixpkgs.nixlore.dev>
References: <99049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99049#issuecomment-700477675
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first guess is that we use a different compiler, maybe gcc instead of clang?  Or maybe we need to use this version of `sincosf` on macos as well, but it's only used on freebsd on windows: https://github.com/embree/embree/blob/80b6f7e97e2e0d1e1de32bd0ccdeeb920adb111a/common/math/math.h#L209-L213
