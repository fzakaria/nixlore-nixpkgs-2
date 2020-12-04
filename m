From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: get write permission on unpacked directory
Date: Fri, 04 Dec 2020 04:12:35 +0000
Message-ID: <105845.rc535822784@nixpkgs.nixlore.dev>
In-Reply-To: <105845.rc535818054@nixpkgs.nixlore.dev>
References: <105845@nixpkgs.nixlore.dev> <105845.rc535818054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105845#discussion_r535822784
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -48,8 +48,15 @@
> [...]
>      # Remove write permissions for files unpacked with write bits set
>      # Fixes https://github.com/NixOS/nixpkgs/issues/38649
> +    #
> +    # However, we should (for the moment) retain write permission on the directory
> +    # itself, to avoid tickling https://github.com/NixOS/nix/issues/4295 in
> +    # single-user Nix installations. This is because in sandbox mode we'll try to
> +    # move the path, and if we don't have write permissions on the directory,
> +    # then we can't update the ".." entry.

Here's a reproducer:

```
mkdir -p /tmp/demonstrate/this/thing
chmod a-w /tmp/demonstrate/this/thing

# This will fail
mv /tmp/demonstrate/this/thing /tmp/demonstrate/thing

chmod u+w /tmp/demonstrate/this/thing

# This will succeed
mv /tmp/demonstrate/this/thing /tmp/demonstrate/thing
```

Note that you must move "thing" out of the directory it's in - otherwise the parent directory is still the same, so you don't need to update "..".
