From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-crate-overrides.nix: prevent `git fetch`
Date: Wed, 05 Apr 2023 22:59:57 +0000
Message-ID: <224893.rc1159105834@nixpkgs.nixlore.dev>
In-Reply-To: <224893.patch.579b812b0e03@nixpkgs.nixlore.dev>
References: <224893@nixpkgs.nixlore.dev> <224893.patch.579b812b0e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224893#discussion_r1159105834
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

this sounds like an upstream bug, the crate version comes with the submodule but not with `.git`
