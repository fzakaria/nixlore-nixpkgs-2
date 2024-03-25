From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stderred
Date: Mon, 25 Mar 2024 08:24:06 +0000
Message-ID: <123057.c2017452007@nixpkgs.nixlore.dev>
In-Reply-To: <123057@nixpkgs.nixlore.dev>
References: <123057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123057#issuecomment-2017452007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can create `shell.nix` like the following:
```nix
let
  pkgs = import <nixpkgs> { };
in
pkgs.mkShell {
  env = {
    LD_PRELOAD = "${pkgs.stderred}/lib/libstderred.so";
  };
}
```
