From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 24 Jul 2023 15:48:30 +0000
Message-ID: <231951.rc1272448898@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1272448898
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,102 @@
> [...]
> +, writeShellScriptBin
> +}:
> +let
> +  uefiPlatform = lib.systems.elaborate "${stdenv.hostPlatform.qemuArch}-windows" // {
> +    rustc.config = "${stdenv.hostPlatform.qemuArch}-unknown-uefi";
> +    useLLVM = true;
> +  };
> +  uefiLinker = writeShellScriptBin "lld-link" ''

This is the implementation of @amjoseph-nixpkgs's idea in #231960, cc @rrbutani FWIW.

It works because Rust will correctly infer from `lld-link` that it has to pass `-flavor link` and fortunately, it works because no "before arguments" gets added here.

Let me know if this is too fragile.
