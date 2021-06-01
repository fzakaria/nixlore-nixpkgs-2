From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix*: bump
Date: Tue, 01 Jun 2021 18:39:38 +0000
Message-ID: <125259.rc643392040@nixpkgs.nixlore.dev>
In-Reply-To: <125259.rc643378474@nixpkgs.nixlore.dev>
References: <125259@nixpkgs.nixlore.dev> <125259.rc643378474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125259#discussion_r643392040
X-GitHub-Login: jonringer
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

I'm trying to keep it consistent with the rest of the file
