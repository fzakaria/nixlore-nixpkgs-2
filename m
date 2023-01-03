From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Tue, 03 Jan 2023 17:27:08 +0000
Message-ID: <208766.c1370037644@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1370037644
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *can*, however, reproduce the issue with a pretty minimal setup:

```
$ cat tmpvm.nix
{
  users.mutableUsers = false;
  users.users.root.hashedPassword = "$6$HuX6Gw0FULy9.XRh$D.Z7qB7PkM69LHD5O/2ThmKJJ9p6R6A4qa9nfuXAkPRkur0GNkK7JECDi45YkA8G6XQToJjvTGnpbGPw.1WA.1";
}
$ command nixos-rebuild build-vm -I nixos-config="$PWD/tmpvm.nix" --no-flake && rm -f nixos.qcow2 && ./result/bin/run-nixos-vm
```
and adding `users.users.root.initialHashedPassword = null;` does indeed solve it.

(Don't worry about that password hash, it's throwaway; the password is "test")
