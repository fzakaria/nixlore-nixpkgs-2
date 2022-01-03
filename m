From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 03 Jan 2022 21:21:05 +0000
Message-ID: <152069.rc777709801@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.aee3050e6a21@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.aee3050e6a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r777709801
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/seafile.nix b/nixos/tests/seafile.nix
> @@ -117,5 +123,8 @@ import ./make-test-python.nix ({ pkgs, ... }:
>            client2.succeed("ls -la test01 >&2")
>  
>            client2.succeed('[ `cat test01/first_file` = "bla" ]')
> +
> +      with subtest("seafdav query"):
> +          client1.succeed("curl --anyauth --user 'admin@myrdd.info:seafile_password' http://server/seafdav | grep 'Authenticated user' >&2")

This should match declared user:
```suggestion
          client1.succeed("curl --anyauth --user 'admin@example.com:seafile_password' http://server/seafdav | grep 'Authenticated user' >&2")
```
