From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Mon, 12 Sep 2022 06:00:14 +0000
Message-ID: <189717.c1243256679@nixpkgs.nixlore.dev>
In-Reply-To: <189717@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#issuecomment-1243256679
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as if commit 81a17f7352bd7acc438c298f317c190d2fbdcc35 from this PR somehow broke my setup.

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
nix-repl> :p val
{ _type = "override"; content = "Europe/Berlin"; priority = 1000; }
```
