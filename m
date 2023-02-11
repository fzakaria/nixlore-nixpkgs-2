From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdot: crashes when used from a buildEnv
Date: Sat, 11 Feb 2023 01:38:16 +0000
Message-ID: <215675.c1426561116@nixpkgs.nixlore.dev>
In-Reply-To: <215675@nixpkgs.nixlore.dev>
References: <215675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215675#issuecomment-1426561116
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge 
I tied using your `xdot-shell.nix`, and it worked for me,

I pinned  nixpkgs to latest master, give this a try
```nix
# xdot-shell.nix
with (import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/ef28602c852604fc9c0381f217938d08e005514f.tar.gz") { });

let
  env = buildEnv {
    name = "could-be-system-path";
    paths = [ xdot ];
  };
in

mkShell {
  packages = [ env ];
}

```

```
nix-shell xdot-shell.nix --command xdot
```
