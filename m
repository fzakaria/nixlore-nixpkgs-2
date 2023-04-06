From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-crate-overrides.nix: prevent `git fetch`
Date: Thu, 06 Apr 2023 20:19:46 +0000
Message-ID: <224893.rc1160223149@nixpkgs.nixlore.dev>
In-Reply-To: <224893.patch.579b812b0e03@nixpkgs.nixlore.dev>
References: <224893@nixpkgs.nixlore.dev> <224893.patch.579b812b0e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224893#discussion_r1160223149
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -85,8 +88,16 @@ in
>    };
>  
>    evdev-sys = attrs: {
> -    nativeBuildInputs = [ pkg-config ];
> +    nativeBuildInputs =
> +      [ pkg-config
> +        python3 autoconf automake libtool  # used only if HOST!=TARGET

can this be put behind a `lib.optionals`?
