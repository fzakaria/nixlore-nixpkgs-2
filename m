From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-crate-overrides.nix: prevent `git fetch`
Date: Thu, 06 Apr 2023 20:12:46 +0000
Message-ID: <224893.rc1160207810@nixpkgs.nixlore.dev>
In-Reply-To: <224893.rc1159105834@nixpkgs.nixlore.dev>
References: <224893@nixpkgs.nixlore.dev> <224893.rc1159105834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224893#discussion_r1160207810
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

It works!

Nice idea, @figsoda.
