From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: modules using type = pkgs.formats.<foo> have odd type descriptions
Date: Sat, 25 Feb 2023 12:58:50 +0000
Message-ID: <199863.c1445115635@nixpkgs.nixlore.dev>
In-Reply-To: <199863@nixpkgs.nixlore.dev>
References: <199863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199863#issuecomment-1445115635
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau: The dash indicates a list element, and your Nix value is an attrset. Try this:
```
settings = {
  users = [
    { name = "myUser"; password = "pass"; }
  ];
};
```
Useful for playing around with Nix/YAML conversion:
```
$ cat $(nix-build -E '((import <nixpkgs> {}).formats.yaml {}).generate "foo" { users = [ { name = "myUser"; password = "pass"; } ]; }')
users:
- name: myUser
  password: pass
```
