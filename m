From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 20:12:03 +0000
Message-ID: <153211.rc778358956@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc778330165@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc778330165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778358956
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,47 @@
> +let
> +  # The warning is in a top-level let binding so it is only printed once.
> +  experimentalWarning = warn "lib.nixos.evalModules is experimental and subject to change. See nixos/lib/default.nix" null;
> +  inherit (nonExtendedLib) warn;
> +  nonExtendedLib = import ../../lib;

This is evaluation order and each line follows step by step from the requirement outlined in the comment.
If I change the order around, the comment comes almost last, or is detached from its context.
Does that change your opinion?
Honest question because I have very little authority when it comes to readability of my own code of course.
