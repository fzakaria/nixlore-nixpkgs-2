From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: broken since 81a17f7352bd7acc438c298f317c190d2fbdcc35 (PR #189717)
Date: Mon, 12 Sep 2022 06:02:40 +0000
Message-ID: <190879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190879
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as if commit 81a17f7352bd7acc438c298f317c190d2fbdcc35 from PR #189717 somehow broke my setup.

```
error: cannot coerce a set to a string

       at /nix/store/wibagkzj3knj4269x289x0jx0kcmgf5c-source/nixos/modules/services/misc/paperless.nix:27:88:

           26|   manage = let
           27|     setupEnv = lib.concatStringsSep "\n" (mapAttrsToList (name: val: "export ${name}=\"${val}\"") env);
             |                                                                                        ^
           28|   in pkgs.writeShellScript "manage" ''
(use '--show-trace' to show detailed location information)
```

with `time.timeZone = "Europe/Berlin"`.

----

Building with debugger gives this:

```
Welcome to Nix 2.12.0pre20220909_aa4ca8b. Type :? for help.

nix-repl> :p val
{ _type = "override"; content = "Europe/Berlin"; priority = 1000; }
```

_Originally posted by @NobbZ in https://github.com/NixOS/nixpkgs/issues/189717#issuecomment-1243256679_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190879
