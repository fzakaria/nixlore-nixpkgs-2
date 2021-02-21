From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etebase-server customIni option is broken
Date: Sun, 21 Feb 2021 10:14:49 +0000
Message-ID: <112834.c782832747@nixpkgs.nixlore.dev>
In-Reply-To: <112834@nixpkgs.nixlore.dev>
References: <112834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112834#issuecomment-782832747
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, `customIni` requires a file path while the documentation makes it seem like the config should be inlined.
I'll start working on improving this right away.

For now, you can do something like this if you don't want to reference a file outside the nix store:
```nix
services.etebase-server.customIni = toString (pkgs.writeText "etebase-server.ini" ''
  [global]
''
```
