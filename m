From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sun, 27 Aug 2023 15:30:01 +0000
Message-ID: <251465.rc1306683504@nixpkgs.nixlore.dev>
In-Reply-To: <251465.rc1306563762@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.rc1306563762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1306683504
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg/default.nix b/pkgs/development/tools/vcpkg/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  # vcpkg needs to be able to write to VCPKG_ROOT, and requires the executable to be in VCPKG_ROOT
> +  # One way to achieve that would be to write a nixos module, but it would be better to be able to
> +  # use vcpkg in a nix-shell
> +  # So here's a wrapper script that will use the current user's home directory to store vcpgk's data
> +  # Note: we cannot use writeShellScript, because the placeholder would refer to the script itself
> +  vcpkgScript =
> +    let
> +      out = placeholder "out";

Let me try to fix it
