From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add test for login
Date: Mon, 03 Aug 2020 21:37:06 +0000
Message-ID: <94617.rc464675420@nixpkgs.nixlore.dev>
In-Reply-To: <94617.rc464638503@nixpkgs.nixlore.dev>
References: <94617@nixpkgs.nixlore.dev> <94617.rc464638503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94617#discussion_r464675420
X-GitHub-Login: 1000101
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

Ok, I think I got it working... but I had to specify the usersFile like this:
```
let

  usersFile = pkgs.writeText "users.auth.php" ''
    admin:$2y$10$ijdBQMzSVV20SrKtCna8gue36vnsbVm2wItAXvdm876sshI4uwy6S:Admin:admin@example.test:user
  '';
...
in
{
...
    services.dokuwiki."site2.local" = {
      usersFile = toString usersFile;
...
```
and then check it like this:
```
...
    machine.succeed(
        "curl -d 'u=admin&p=password' --cookie-jar cjar http://site2.local/doku.php?do=login",
        "curl --cookie cjar --cookie-jar cjar http://site2.local/doku.php?do=login | grep 'Logged in as: <bdi>Admin</bdi>'",
    )
```
