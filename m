From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdot: crashes when used from a buildEnv
Date: Mon, 13 Feb 2023 15:03:21 +0000
Message-ID: <215675.c1428094148@nixpkgs.nixlore.dev>
In-Reply-To: <215675@nixpkgs.nixlore.dev>
References: <215675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215675#issuecomment-1428094148
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, you're right. I should've checked the master myself. For the reference, the error can be reproduced with this revision of nixpkgs:

```
# xdot-shell.nix
with (import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/285b3ff0660640575186a4086e1f8dc0df2874b5.tar.gz") { });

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

Closing the issue since it works on the current master and unstable
