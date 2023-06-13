From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 17:27:09 +0000
Message-ID: <231951.rc1228469767@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1228368521@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1228368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228469767
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +, binutils-unwrapped
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {

I really don't want to set even more of a precedent that re-importing Nixpkgs like this is okay.  (I would have objected to the rust-hypervisor-firmware change if I'd noticed it in time.)  We need a consensus on how to handle UEFI.  There are still open questions that are waiting for an answer from you — does building for Windows even work for aarch64 UEFI, for example?  @amjoseph-nixpkgs had a convincing sounding opinion that it would not.
