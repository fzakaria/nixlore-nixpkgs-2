From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Sat, 08 Oct 2022 17:46:20 +0000
Message-ID: <194937.rc990669176@nixpkgs.nixlore.dev>
In-Reply-To: <194937.rc990660169@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.rc990660169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990669176
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -66,31 +66,28 @@
> [...]
> -    fetchSubmodules = true;
> -  };
> -
> -  wxGTK' = wxGTK.overrideAttrs (oldAttrs: rec {
> -    src = wxWidgets_src;
> +  wxGTK' = if stdenv.isDarwin then wxGTK31 else
> +  wxGTK31.overrideAttrs (oldAttrs: rec {
> +    version = "3.1.3.1-${pname}";

It seemed to me that most distributions target the official wxGTK31 [(Arch)](https://archlinux.org/packages/community/x86_64/audacity/) / wxGTK32 [(Debian)](https://packages.debian.org/fr/sid/audacity) instead of the Audacity's fork, so I pushed another commit to target wxGTK32.
