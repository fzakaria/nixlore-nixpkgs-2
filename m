From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Thu, 04 Apr 2024 20:05:36 +0000
Message-ID: <239384.c2038112566@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-2038112566
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpick https://github.com/NixOS/nixpkgs/pull/287609 was the first step in a more general solution. The next step is a PR to add a way to override the SDK used by `rustPlatform`, which is also needed by a few other Rust-based applications (lapce, neovide).

I’m not sure yet what that will look like. Most likely, something like `rustPlatform.overrideSDK` or `rustPlatform.override { stden = … }`.
