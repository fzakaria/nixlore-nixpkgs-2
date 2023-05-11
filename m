From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden: 2023.3.2 -> 2023.4.0; backport update to build against Node 18
Date: Thu, 11 May 2023 09:05:18 +0000
Message-ID: <230971.rc1190868363@nixpkgs.nixlore.dev>
In-Reply-To: <230971.patch.7e50f350d309@nixpkgs.nixlore.dev>
References: <230971@nixpkgs.nixlore.dev> <230971.patch.7e50f350d309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230971#discussion_r1190868363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -22,23 +23,32 @@ let
> [...]
>      repo = "clients";
>      rev = "desktop-v${version}";
> -    sha256 = "sha256-KQDM7XDUA+yRv8y1K//rMCs4J36df42RVsiAXazJeYQ=";
> +    sha256 = "sha256-TTKDl6Py3k+fAy/kcyiMbAAKQdhVnZTyRXV8D/VpKBE=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Bump electron to 24 and node to 18
    (fetchpatch {
```
