From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add test for login
Date: Mon, 03 Aug 2020 18:59:24 +0000
Message-ID: <94617.rc464603909@nixpkgs.nixlore.dev>
In-Reply-To: <94617.patch.20f052b6f698@nixpkgs.nixlore.dev>
References: <94617@nixpkgs.nixlore.dev> <94617.patch.20f052b6f698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94617#discussion_r464603909
X-GitHub-Login: Stekke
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
> +        "curl -sSfL --data 'u=admin' --data 'p=password' 'http://site2.local/doku.php?do=login'"

The returned page should have your username on it if the login was successful, so perhaps a ` | grep 'admin'` can be added?
