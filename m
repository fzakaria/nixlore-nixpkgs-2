From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: 1.9.0 -> 2.0.0 | dgilman fork
Date: Tue, 04 Oct 2022 23:34:41 +0000
Message-ID: <191144.rc987412100@nixpkgs.nixlore.dev>
In-Reply-To: <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
References: <191144@nixpkgs.nixlore.dev> <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191144#discussion_r987412100
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,56 +1,33 @@
> [...]
> -        name = "fix_missing_ptr_deref.patch";
> -        url = "https://aur.archlinux.org/cgit/aur.git/plain/fix_missing_ptr_deref.patch?h=aacgain-cvs&id=e1a19c920f57063e64bab75cb0d8624731f6e3d7";
> -        sha256 = "1cq7r005nvmwdjb25z80grcam7jv6k57jnl2bh349mg3ajmslbq9";
> -      }}
> -    )
> -  '';
> +  buildInputs = [
> +    pkgs.cmake pkgs.autoconf pkgs.automake pkgs.libtool

Move `cmake` to `nativeBuildInputs`.
