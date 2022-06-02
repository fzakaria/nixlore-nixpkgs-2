From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Thu, 02 Jun 2022 14:45:05 +0000
Message-ID: <172376.c1144951290@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1144951290
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check-pointing some notes:

- The [`xcbuildHook`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/xcbuild/setup-hook.sh) looks for a project that doesn't seem to exist in the derivation.
- It feels like cheating, but I looked at how homebrew builds spidermonkey. I didn't see `xcodebuild` used there; however, it seems like they're using [LLVM](https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/spidermonkey.rb#L34) and [configure / make / make install](https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/spidermonkey.rb#L61-L75).
- When I removed `xcbuildHook` and threw `llvm` in as a native build input the build fails on a configure step that does `xcrun --show-sdk-path` with an error `FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'` ([full trace](https://gist.github.com/johnjameswhitman/e8ea7f1c2164a0538e42fb3bb14e21e5))
