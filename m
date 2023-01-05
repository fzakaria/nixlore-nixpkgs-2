From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 10:50:49 +0000
Message-ID: <209063.rc1062344894@nixpkgs.nixlore.dev>
In-Reply-To: <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.patch.03da08b24d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1062344894
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -109,12 +106,13 @@ let
> [...]
> -  # coreutils, GCC, etc.
> -
> +  # The bootstrap process proceeds in several steps. Our high-level plan
> +  # is the following:
> +  #
> +  # - build binutils with bootstrapTools
> +  # - build gcc with bootstrapTools
> +  # - build glibc with bootstrapTools + gcc from nixpokgs (embed libgcc_s.so.1)

```suggestion
  # - build glibc with bootstrapTools + gcc from nixpkgs (embed libgcc_s.so.1)
```
