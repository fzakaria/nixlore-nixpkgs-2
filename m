From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Sat, 15 Feb 2025 21:20:04 +0000
Message-ID: <194957.rc1957192912@nixpkgs.nixlore.dev>
In-Reply-To: <194957.rc1957106501@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev> <194957.rc1957106501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1957192912
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  configureFlags = lib.optional stdenv.isDarwin "--enable-infoplist";
> +
> +  meta = {
> +    description = "Emulates a smart card and makes it accessible through PC/SC";
> +    homepage = "http://frankmorgner.github.io/vsmartcard/virtualsmartcard/README.html";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.all;

Okay, I'll mark Darwin as broken for now. I  considered setting platforms to Linux only, since I don't have a Darwin system to test. But the upstream supports it so I'll leave it for interested contributors to jump off from.
