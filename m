From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-crate-overrides.nix: prevent `git fetch`
Date: Thu, 06 Apr 2023 05:47:49 +0000
Message-ID: <224893.rc1159307996@nixpkgs.nixlore.dev>
In-Reply-To: <224893.rc1159105834@nixpkgs.nixlore.dev>
References: <224893@nixpkgs.nixlore.dev> <224893.rc1159105834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224893#discussion_r1159307996
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -86,6 +86,13 @@ in
>    evdev-sys = attrs: {
>      nativeBuildInputs = [ pkg-config ];
>      buildInputs = [ libevdev ];
> +
> +    # upstream has a separate and totally unnecessary codepath for
> +    # host!=target which does things like fetching git repositories

Sorry, the "crate version"?  I don't quite understand.

The "unnecessary codepath" I refer to is this:

~~https://github.com/ndesh26/evdev-rs/blob/320c6f75ed750bdd3ad9e6c0036f5dc74a8e4c51/evdev-sys/build.rs#L20-L52~~

Sorry, wrong link; I meant:

https://github.com/ndesh26/evdev-rs/blob/320c6f75ed750bdd3ad9e6c0036f5dc74a8e4c51/evdev-sys/build.rs#L54-L116

Note that the `if` block preceding the block that I've linked to will `return Ok()` (or fail) for native builds.  So the block of code I link to is reachable only for `HOST!=TARGET` builds.
