From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 21:04:41 +0000
Message-ID: <133984.rc748765538@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc748761419@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc748761419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r748765538
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
> @@ -11,26 +11,54 @@
> [...]
> +        cp --reflink=auto go.* $out/
> +      '';
> +    };
>  
> -    vendorSha256 = "sha256-giOaldV46aBqXyFH/cQVsbUr6Rb4VMhbBO86o48tRZY=";
> +    patches = [
> +      # Update go-redis to support Unix sockets
> +      patches/redis-socket/build/v3-0001-worker-update-go-redis-to-support-Unix-sockets.patch

I've committed this, believing my path was wrong, but it was not, I'll revert.
