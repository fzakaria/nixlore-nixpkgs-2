From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Thu, 02 Sep 2021 14:01:01 +0000
Message-ID: <135479.rc701113361@nixpkgs.nixlore.dev>
In-Reply-To: <135479.patch.e8b6e35ff259@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.patch.e8b6e35ff259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r701113361
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/livesplit-core/default.nix b/pkgs/development/libraries/livesplit-core/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "livesplit";
> +    repo = pname;
> +    rev = "6fb02347f0ec4db8fb4bd8e284f8a8bc71e15686";
> +    sha256 = "0279hmlcdpbd5g6x02vp8gq8zj8j37kzw6d5k892rp5fr4z5xkga";
> +  };
> +
> +  # Upstream does not provide a lockfile for cargo dependency versions, so we use our own.

Please add some more explanation here. You should mention that
- this is a library, so it's not customary to include a `Cargo.lock` in the upstream repository.
- we need locked dependencies for packaging.
- we don't usually package rust libraries (I think? I'm not an expert here) but we need to package this one since a non-rust package (redtimer) depends on it.

Basically everything that was discussed [here](https://github.com/NixOS/nixpkgs/pull/135479#discussion_r698872792). You could also link that discussion.
