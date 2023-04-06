From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-crate-overrides.nix: prevent `git fetch`
Date: Thu, 06 Apr 2023 14:00:29 +0000
Message-ID: <224893.rc1159843426@nixpkgs.nixlore.dev>
In-Reply-To: <224893.rc1159105834@nixpkgs.nixlore.dev>
References: <224893@nixpkgs.nixlore.dev> <224893.rc1159105834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224893#discussion_r1159843426
X-GitHub-Login: figsoda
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

This line is what I'm referring to:
https://github.com/ndesh26/evdev-rs/blob/320c6f75ed750bdd3ad9e6c0036f5dc74a8e4c51/evdev-sys/build.rs#L54

If you use evdev-sys as a crate, the submodule exists, so the `git submodule update` command doesn't need to be run, but the `.git` directory is absent (probably ignored by `cargo publish`), so it still tries to update anyway. The rest of the function doesn't seem to do any fetching.
