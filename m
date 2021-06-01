From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix*: bump
Date: Tue, 01 Jun 2021 18:18:02 +0000
Message-ID: <125259.rc643378474@nixpkgs.nixlore.dev>
In-Reply-To: <125259.patch.ff50095bd412@nixpkgs.nixlore.dev>
References: <125259@nixpkgs.nixlore.dev> <125259.patch.ff50095bd412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125259#discussion_r643378474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -119,9 +119,12 @@ common =
> [...]
> -          "--disable-init-state"
>            "--enable-gc"
>          ]
> +        ++ lib.optionals (!is24) [
> +          # option was removed in 2.4
> +          "--disable-init-state"
> +        ]
>          ++ lib.optionals stdenv.isLinux [

```suggestion
        ] ++ lib.optionals (!is24) [
          # option was removed in 2.4
          "--disable-init-state"
        ] ++ lib.optionals stdenv.isLinux [
```
