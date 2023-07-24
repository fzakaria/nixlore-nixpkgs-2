From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 24 Jul 2023 15:49:27 +0000
Message-ID: <231951.rc1272449976@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1272449976
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,102 @@
> [...]
> +    rustc.config = "${stdenv.hostPlatform.qemuArch}-unknown-uefi";
> +    useLLVM = true;
> +  };
> +  uefiLinker = writeShellScriptBin "lld-link" ''
> +    exec ${buildPackages.llvmPackages_15.lld}/bin/lld-link "$@"
> +    '';
> +
> +  uefiBintools = buildPackages.llvmPackages_15.clang.bintools.override {

@amjoseph-nixpkgs Would that be okay if I wired this in the `cc-wrapper` directly to expose all the `lld-` variants if they are available for LLVM-based cc-wrappers so I would not need to do this here and everyone can benefit from it.
