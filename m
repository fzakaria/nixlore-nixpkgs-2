From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Sun, 25 Jun 2023 21:03:49 +0000
Message-ID: <239384.c1606260816@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1606260816
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this might be a toolchain bug?

Some stuff I dug up:
* https://github.com/curl/curl/issues/5210
* https://github.com/mono/mono/issues/19393

I'm not sure if we're running into the exact same thing or what that thing even is though. It looks like `__darwin_check_fd_set_overflow` is only available on macOS 11 and above and should be in `libSystem`. We could try `-Wl,-U,___darwin_check_fd_set_overflow` at the risk of breaking things. Or maybe we need to set `-mmacosx-version-min`/`MACOSX_DEPLOYMENT_TARGET` (but I guess `darwin.apple_sdk_11_0.callPackage` might already handle that)?
