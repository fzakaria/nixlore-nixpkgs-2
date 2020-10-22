From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Thu, 22 Oct 2020 16:17:10 +0000
Message-ID: <97801.c714603787@nixpkgs.nixlore.dev>
In-Reply-To: <97801@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#issuecomment-714603787
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This change makes it very hard to have the same configuration for unstable and stable. Could we at least make `services.dbus.socketActivated = true;` a warning instead of a hard error?
>
> This PR used mkRemovedOptionModule, which as described in modules.nix
>
> ```
> Return a module that causes a warning to be shown if the
> specified option is defined
> ```
>
> should **not** throw a hard error. Can you please paste a trace etc.?
```nix
let

  configuration = { config, pkgs, ... }: {
    services.dbus.socketActivated = true;
  };

  nixos = import <nixpkgs/nixos> { configuration = configuration; };

in nixos.vm
```
```
$ nix-build foo.nix
error:
Failed assertions:
- The option definition `services.dbus.socketActivated' in `<unknown-file>' no longer has any effect; please remove it.
The user D-Bus session is now always socket activated and this option can safely be removed.

(use '--show-trace' to show detailed location information)
```
