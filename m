From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Mon, 09 Oct 2023 17:30:32 +0000
Message-ID: <259629.rc1350595221@nixpkgs.nixlore.dev>
In-Reply-To: <259629.rc1349746431@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.rc1349746431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1350595221
X-GitHub-Login: panicgh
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

> If they'd be used and not dead code, the linker would emit an unresolved symbol error, right?

Correct. Also sigrok worked fine without those pkgs. The warnings have been around for years.
