From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Mon, 21 Feb 2022 00:24:47 +0000
Message-ID: <156413.rc810709888@nixpkgs.nixlore.dev>
In-Reply-To: <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r810709888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -66,21 +99,40 @@ stdenv.mkDerivation rec {
> [...]
> +    /* This patch fixes test compile issues with glibc 2.33+. */
> +    {
> +      name = "fix-glibc-2.33";
> +      sha256 = "PzxqtFyLy9KF1eA9AAKg1tu+ggRdvu7leuvXifayIcc=";
> +      url = "https://github.com/klee/klee/pull/1385.patch";
> +    }
> +
> +    /* /etc/mtab doesn't exist in the Nix build sandbox. */

```suggestion
    # /etc/mtab doesn't exist in the Nix build sandbox.
```
