From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: 1.9.4 -> 1.10.1, enable on arm
Date: Sat, 11 Sep 2021 20:18:07 +0000
Message-ID: <137154.rc706665639@nixpkgs.nixlore.dev>
In-Reply-To: <137154.rc706663649@nixpkgs.nixlore.dev>
References: <137154@nixpkgs.nixlore.dev> <137154.rc706663649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137154#discussion_r706665639
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bandwidth/default.nix b/pkgs/tools/misc/bandwidth/default.nix
> @@ -6,21 +6,41 @@ let
> [...]
> +  ''
> +  # Fix wrong comment character
> +  + ''
> +    sed -i 's,# 32,; 32,g' routines-x86-32bit.asm
> +  ''
> +  # Fix missing symbol exports for macOS clang
> +  + ''
> +    echo global _VectorToVector128 >> routines-x86-64bit.asm

Done
