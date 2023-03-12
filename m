From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_itch:_error:_Package_=E2=80=98electron-11.5.0=E2=80=99_is_m?= =?utf-8?q?arked_as_insecure,_refusing_to_evaluate.?=
Date: Sun, 12 Mar 2023 17:41:32 +0000
Message-ID: <220844.c1465256711@nixpkgs.nixlore.dev>
In-Reply-To: <220844@nixpkgs.nixlore.dev>
References: <220844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220844#issuecomment-1465256711
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an upstream issue, trying to use a newer Electron version makes Itch straight up not work (it gets stuck at the initial loading).
https://github.com/itchio/itch unfortunately seems to be abandoned.
There technically is a new version (25.6.1-canary), but it hasn't been distributed as a binary on https://broth.itch.ovh/, and looking at the commits it doesn't change much.
There is really nothing that can be done here.
You can do this on your `configuration.nix` if you don't care about the security risks:
```nix
  nixpkgs.config.permittedInsecurePackages = [
    "electron-11.5.0"
  ];
```
