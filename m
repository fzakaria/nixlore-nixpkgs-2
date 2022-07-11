From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidious: unstable-2022-05-11 -> unstable-2022-07-10
Date: Mon, 11 Jul 2022 19:30:24 +0000
Message-ID: <176392.rc918281021@nixpkgs.nixlore.dev>
In-Reply-To: <176392.patch.1cb6918b9bdc@nixpkgs.nixlore.dev>
References: <176392@nixpkgs.nixlore.dev> <176392.patch.1cb6918b9bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176392#discussion_r918281021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -60,7 +60,7 @@ info "Running scripts/fetch-player-dependencies.cr..."
>  git -C "$git_dir" reset --hard "$new_rev"
>  (cd "$git_dir" && crystal run scripts/fetch-player-dependencies.cr -- --minified)
>  rm -f "$git_dir/assets/videojs/.gitignore"
> -videojs_new_sha256=$(nix hash-path --type sha256 --base32 "$git_dir/assets/videojs")
> +videojs_new_sha256=$(nix --extra-experimental-features nix-command hash path --type sha256 --base32 "$git_dir/assets/videojs")

```suggestion
videojs_new_sha256=$(nix-hash --type sha256 --base32 "$git_dir/assets/videojs")
```

Let's use stable commands when possible
