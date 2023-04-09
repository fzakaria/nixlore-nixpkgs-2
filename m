From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Sun, 09 Apr 2023 14:07:45 +0000
Message-ID: <221413.c1501137469@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1501137469
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where is [rustFlagsFor stdenv.buildPlatform](https://github.com/NixOS/nixpkgs/pull/211868/files#diff-2a79b4186adc4c3de92060336b2905dee2645d53964ca4dd9bdc22ee409d3a61R113) supposed to go?

The issue is that Cargo does not have a proper way of specifying this, without breaking the RUSTFLAGS environment variable.
Honestly we should eventually wrap the rustc or something, so that our flags are used even for other build systems than cargo, and _"just work"_ transparently.
But nobody has figured this out yet.
