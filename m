From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjack2 doesn't cross-compile
Date: Fri, 01 Jan 2021 18:38:51 +0000
Message-ID: <96548.c753362788@nixpkgs.nixlore.dev>
In-Reply-To: <96548@nixpkgs.nixlore.dev>
References: <96548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96548#issuecomment-753362788
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde looking at your log message, it looks for `pkgconfig` in `/nix/store/57vnlndwnjsxrsyf787d486xhvjkfd3d-armv6l-unknown-linux-gnueabihf-pkg-config-wrapper-0.29.2/bin`, which only contains a cross-compiled-for-armv6l `bin/armv6l-unknown-linux-gnu-pkg-config` binary.

It's a bit confusing, as `pkg-config` is passed in `nativeBuildInputs`.
