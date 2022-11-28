From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shells/zsh: add zsh-histdb
Date: Mon, 28 Nov 2022 02:41:03 +0000
Message-ID: <203103.rc1033075142@nixpkgs.nixlore.dev>
In-Reply-To: <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
References: <203103@nixpkgs.nixlore.dev> <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203103#discussion_r1033075142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-histdb/default.nix b/pkgs/shells/zsh/zsh-histdb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      db_migrations/0to2.sql
> +
> +    patchShebangs $out/share/zsh/plugins/histdb/histdb-migrate
> +    patchShebangs $out/share/zsh/plugins/histdb/histdb-merge
> +    substituteInPlace $out/share/zsh/plugins/histdb/histdb-merge \
> +        --replace sqlite3 /bin/sqlite3
> +    substituteInPlace $out/share/zsh/plugins/histdb/histdb-migrate \
> +        --replace sqlite3 /bin/sqlite3

That will not work on NixOS
