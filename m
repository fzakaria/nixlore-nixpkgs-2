From: "caplod" <caplod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Thu, 04 Dec 2025 07:15:41 +0000
Message-ID: <197598.c3610637993@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-3610637993
X-GitHub-Login: caplod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also stumbled over this.

You have to write without the quotes:
```
nix-repl> pkgs = import <nixpkgs> {}

nix-repl> settings = { mediagoblin.plugins.basic_auth = [{ test = "bla"; }]; }

nix-repl> :b (pkgs.formats.toml { }).generate "settings.conf" settings

This derivation produced the following outputs:
  out -> /nix/store/6vn65y4pm9p50iywhgzrb1s0bjr6cwdk-settings.conf

cat /nix/store/6vn65y4pm9p50iywhgzrb1s0bjr6cwdk-settings.conf

[[mediagoblin.plugins.basic_auth]]
test = "bla"
```
