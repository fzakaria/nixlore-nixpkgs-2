From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Mon, 03 Jul 2023 21:30:55 +0000
Message-ID: <241339.rc1251292123@nixpkgs.nixlore.dev>
In-Reply-To: <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1251292123
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Prettier, as a daemon, for improved formatting speed";
> +    homepage = "https://github.com/fsouza/prettierd";
> +    license = licenses.isc;
> +    changelog = "https://github.com/fsouza/prettierd/blob/main/CHANGELOG.md";
> +    mainProgram = "prettierd";
> +    platforms = lib.platforms.linux;

You have a `with lib;` in that scope, thus you can omit `lib` here:

```suggestion
    platforms = platforms.linux;
```
