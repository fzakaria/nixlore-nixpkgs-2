From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Sat, 12 Sep 2020 12:29:26 +0000
Message-ID: <97801.rc487404899@nixpkgs.nixlore.dev>
In-Reply-To: <97801.rc487399922@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev> <97801.rc487399922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#discussion_r487404899
X-GitHub-Login: rycee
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

Sounds like a good idea. I changed to using a subshell.
