From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 17:05:36 +0000
Message-ID: <111932.rc570392858@nixpkgs.nixlore.dev>
In-Reply-To: <111932.patch.2b94e5d934bb@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev> <111932.patch.2b94e5d934bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932#discussion_r570392858
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -45,16 +45,17 @@
> [...]
> +      # However, we should (for the moment) retain write permission on the directory
> +      # itself, to avoid tickling https://github.com/NixOS/nix/issues/4295 in
> +      # single-user Nix installations. This is because in sandbox mode we'll try to
> +      # move the path, and if we don't have write permissions on the directory,
> +      # then we can't update the ".." entry.
>        chmod -R a-w "$out"
>        chmod u+w "$out"
>      '';

With @veprbl's & @adisbladis's suggestions, this can be reduced to:
```suggestion
    + ''
      ${extraPostFetch}
    ''
    # Remove non-owner write permissions
    # Fixes https://github.com/NixOS/nixpkgs/issues/38649
    + ''
      chmod 755 "$out"
    '';
```
