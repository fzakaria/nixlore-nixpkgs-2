From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Fri, 04 Mar 2022 23:52:26 +0000
Message-ID: <161522.rc819988571@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc819971359@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc819971359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r819988571
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/default.nix b/pkgs/misc/dxvk/default.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, pkgs
> +, stdenv
> +, fetchFromGitHub
> +, pkgsCross
> +  # Make it easy for users to build different versions of DXVK if those have better compatability
> +  # with their games.

I’ll refactor it to use the self pattern and add comments explaining why it’s doing what it’s doing, but DXVK needs to be two derivations. The core derivation builds Windows DLLs. The one that most users will use is for Unix and builds the Windows derivation with the correct cross compilers. It provides a setup script (to set up a Wine prefix for DXVK) and the DLLs in a `bin` output.
