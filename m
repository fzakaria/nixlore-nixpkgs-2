From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Mon, 09 Oct 2023 16:40:58 +0000
Message-ID: <259629.rc1350540971@nixpkgs.nixlore.dev>
In-Reply-To: <259629.rc1349746431@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.rc1349746431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1350540971
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -1,45 +1,38 @@
> [...]
> -      url = "https://github.com/sigrokproject/pulseview/commit/ae726b70a7ada9a4be5808e00f0c951318479684.patch";
> -      hash = "sha256-6bFXFAnTO+MBUmslw55gWWSCCPwnejqKGpHeJOoH0e8=";
> -    })
> +  ] ++ lib.optionals stdenv.isLinux [
> +    bluez
> +    util-linux
> +    libselinux
> +    libsepol

I'm not convinced either, but I am not sure if having warnings about missing libraries is better, especially if it ends up affecting behavior, which I am not certain about.

Perhaps it is worth looking into fixing the `gio` pkgconf file if they are truly unused?
If they'd be used and not dead code, the linker would emit an unresolved symbol error, right?
