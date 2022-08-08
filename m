From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _3mux: fix build on Darwin
Date: Mon, 08 Aug 2022 21:56:45 +0000
Message-ID: <185621.rc940698634@nixpkgs.nixlore.dev>
In-Reply-To: <185621.patch.ddc57cfc0c2b@nixpkgs.nixlore.dev>
References: <185621@nixpkgs.nixlore.dev> <185621.patch.ddc57cfc0c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185621#discussion_r940698634
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/3mux/default.nix b/pkgs/tools/misc/3mux/default.nix
> @@ -11,9 +11,17 @@ buildGoModule rec {
>      sha256 = "sha256-QT4QXTlJf2NfTqXE4GF759EoW6Ri12lxDyodyEFc+ag=";
>    };
>  
> +  patches = [
> +    # Fix the build for Darwin when building with Go 1.18.
> +    (fetchpatch {
> +      url = "https://github.com/aaronjanse/3mux/pull/127/commits/91aed826c50f75a5175b63c72a1fb6a4ad57a008.patch";

```suggestion
      name = "darwin-go-1.18-fix.patch";
      url = "https://github.com/aaronjanse/3mux/pull/127/commits/91aed826c50f75a5175b63c72a1fb6a4ad57a008.patch";
```
