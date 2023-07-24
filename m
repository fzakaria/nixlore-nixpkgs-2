From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Mon, 24 Jul 2023 16:04:00 +0000
Message-ID: <231951.rc1272467323@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1272467323
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,102 @@
> [...]
> +    '';
> +  };
> +
> +  uefiCC = buildPackages.llvmPackages_15.clang; #.override {
> + #   bintools = uefiBintools;
> + # };
> +
> +  hostUefiStdenv = overrideCC (stdenv.override (old: {

Here, I'm kinda annoyed and I don't know how to deal with it, I discussed it quickly with @Mic92 IRL.

The lanzaboote stub is a binary that is made to run in a UEFI environment, that is lanzaboote stub's hostSystem = UEFI triple of that architecture.

The problem with that is that the tool needs to build it as **data** (not executable code on the tool's host platform which is a Linux environment.), I am not sure what is the proper way or semantic to say "I want to build this that is for another host system as data please", this sounds like cross compilation with build=Linux environment, host=target=UEFI.

The problem is that I need a rustc with build=host, target=UEFI and because rustc is not yet able to compile std for more than its host target, it means, I need to build a fake host uefi stdenv to make rustc understand that I want an extra target that is uefi.

Then I need to plug this rustc variant into a `uefiRustPlatform` with a `uefiStdenv` where build=Linux environment and hostPlatform=targetPlatform.

Does it make sense? Is there a way to simplify it further? Is the only proper fix to refactor the `rustc.nix` process to support `extraTargets` or split up stage0 (rustc binary) → stage1 (host compiler) → stage2 (host compiler), stage 2 (host std), stage 2 (std of a target X) → rustc drv wrapper that assembles a subset of all of this by copying stuff.
