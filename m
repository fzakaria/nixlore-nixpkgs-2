From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 20:14:35 +0000
Message-ID: <133984.rc748761419@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.ca8e051617dd@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.ca8e051617dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r748761419
X-GitHub-Login: SuperSandro2000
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

```suggestion
      patches/v3-0001-worker-update-go-redis-to-support-Unix-sockets.patch
```
