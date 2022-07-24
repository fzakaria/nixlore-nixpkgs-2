From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] JabRef: 5.5 -> 5.6
Date: Sun, 24 Jul 2022 08:35:54 +0000
Message-ID: <182633.rc928220344@nixpkgs.nixlore.dev>
In-Reply-To: <182633.rc928189252@nixpkgs.nixlore.dev>
References: <182633@nixpkgs.nixlore.dev> <182633.rc928189252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182633#discussion_r928220344
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -1,73 +1,144 @@
> [...]
> -    broken = (stdenv.isLinux && stdenv.isAarch64);
>      description = "Open source bibliography reference manager";
>      homepage = "https://www.jabref.org";
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode  # source bundles dependencies as jars
> +      binaryNativeCode  # source bundles dependencies as jars
> +    ];

Thanks for mentioning, all checks passing now.
