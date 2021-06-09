From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers=false and root.hashedPassword is set, yet nixos-install prompts for password:
Date: Wed, 09 Jun 2021 07:26:26 +0000
Message-ID: <95778.c857456741@nixpkgs.nixlore.dev>
In-Reply-To: <95778@nixpkgs.nixlore.dev>
References: <95778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95778#issuecomment-857456741
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is still present in 21.05 and is not limited to nixos-install. 
On a fresh installation, the following configuration can show the problem with a simple nixos-rebuild.

* this simple config will not produce a password entry in `/etc/shadow`: https://gist.github.com/grische/e539d807401baf1ebd5991fa8b009802
  ```
  [root@cs-nixos:~]# grep root /etc/shadow
  root:!:1::::::
  ```
* changing `mutableUsers = false;` will produce a password entry in `/etc/shadow`
  ```
  [root@cs-nixos:~]# grep root /etc/shadow
  root:$6$970P0wvKXqp8ZGO6$HbAHNz1fgC8mbJgKtjBt3dr3L2SrUEDNUnbp0OPHqI.WK8iW/O.B9WeHcK3B1oBkS/1k2tYDR5pnjXaXzszcF/:1::::::
  ```
