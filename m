From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add test for login
Date: Mon, 03 Aug 2020 22:52:24 +0000
Message-ID: <94617.rc464702770@nixpkgs.nixlore.dev>
In-Reply-To: <94617.rc464638503@nixpkgs.nixlore.dev>
References: <94617@nixpkgs.nixlore.dev> <94617.rc464638503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94617#discussion_r464702770
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
> @@ -70,6 +71,18 @@ in {
> [...]
> +
> +    users_file = open("/tmp/users.auth.php", "a")
> +    users_file.write(
> +        "admin:$2y$10$ijdBQMzSVV20SrKtCna8gue36vnsbVm2wItAXvdm876sshI4uwy6S:Admin:admin@example.test:user\n"
> +    )
> +    users_file.close()
> +    machine.succeed(
> +        "curl -sSfL --data 'u=admin' --data 'p=password' 'http://site2.local/doku.php?do=login' | grep 'Admin'"

Using the cookie jar seems like the sensible option.

`/tmp/users.auth.php` did not work because the file was lost somewhere between the `testScript` and `machine.succeed`. Using `machine.succeed` to write the file works. I would prefer this in favor of the approach involving `let usersFile`, since in that case the file would be write-only, which is different from production.
