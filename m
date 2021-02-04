From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 15:53:29 +0000
Message-ID: <111932.rc570336017@nixpkgs.nixlore.dev>
In-Reply-To: <111932.patch.2b94e5d934bb@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev> <111932.patch.2b94e5d934bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932#discussion_r570336017
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -45,16 +45,17 @@
> [...]
> -    # itself, to avoid tickling https://github.com/NixOS/nix/issues/4295 in
> -    # single-user Nix installations. This is because in sandbox mode we'll try to
> -    # move the path, and if we don't have write permissions on the directory,
> -    # then we can't update the ".." entry.
>      + ''
> +      ${extraPostFetch}
> +
> +      # Remove write permissions for files unpacked with write bits set

Putting this comment inside the derivations seems silly, better turn them back to a Nix comment.
