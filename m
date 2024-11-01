From: "tennox" <tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] task-keeper: init at 0.12.2
Date: Fri, 01 Nov 2024 17:18:55 +0000
Message-ID: <236516.rc1826091996@nixpkgs.nixlore.dev>
In-Reply-To: <236516.rc1814456486@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev> <236516.rc1814456486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516#discussion_r1826091996
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/task-keeper/default.nix b/pkgs/tools/misc/task-keeper/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "tennox"; # Using my fork because of https://github.com/linux-china/task-keeper/pull/5
> +    repo = "task-keeper";
> +    rev = "2a793dd7082259eab084f62bfd3a281f93c82a74";
> +    hash = "sha256-oPdg8abAM+uSzx0OhRjDlTf4GdfmT9ALqTaH8u/9PUk=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

Alright, thanks for the explanation - I've [committed](https://github.com/NixOS/nixpkgs/pull/236516/commits/aef94e6b6b8cc62510cbaa9445b16850c9c9d051) to nixpkgs & set `lockFile = "${./.}/Cargo.lock";`.
This works for me now:
`nix-build --option allow-import-from-derivation false -A task-keeper`

I've also updated to most recent version & bumped my PR to the upstream repo to commit Cargo.lock to there.
