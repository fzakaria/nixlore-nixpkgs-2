From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Fri, 23 Apr 2021 16:02:27 +0000
Message-ID: <120009.rc619333755@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc619002604@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc619002604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r619333755
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intbitset/default.nix b/pkgs/development/python-modules/intbitset/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit pname version;
> +    sha256 = "44bca80b8cc702d5a56f0686f2bb5e028ab4d0c2c1761941589d46b7fa2c701c";
> +  };
> +
> +  patches = [
> +    # fixes compilation on aarch64 and determinism (uses -march=core2 and
> +    # -mtune=native)
> +    ./remove-impure-tuning.diff

imho calling it .patch is misleading if it contains a diff. Since a patch is the convention, and the list is called patches, let's make it a patch called .patch.
