From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Sat, 12 Sep 2020 11:28:46 +0000
Message-ID: <97801.rc487399922@nixpkgs.nixlore.dev>
In-Reply-To: <97801.patch.fbc5093649b1@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev> <97801.patch.fbc5093649b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#discussion_r487399922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-systemd-user-units.sh b/pkgs/build-support/setup-hooks/move-systemd-user-units.sh
> @@ -0,0 +1,24 @@
> [...]
> +    local target="$prefix/share/systemd/user"
> +    echo "moving $source/* to $target"
> +    mkdir -p "$target"
> +    shopt -s dotglob
> +    for i in "$source"/*; do
> +        mv "$i" "$target"
> +    done
> +    shopt -u dotglob

How about moving this to a subshell to avoid side effects?

```suggestion
    ( 
      shopt -s dotglob
      for i in "$source"/*; do
          mv "$i" "$target"
      done
    )
```
