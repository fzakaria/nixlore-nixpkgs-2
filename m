From: "pierre-thierry" <pierre-thierry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factor is not runnable
Date: Sat, 29 Jan 2022 01:08:23 +0000
Message-ID: <136400.c1024789055@nixpkgs.nixlore.dev>
In-Reply-To: <136400@nixpkgs.nixlore.dev>
References: <136400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136400#issuecomment-1024789055
X-GitHub-Login: pierre-thierry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed `factor` from the PR and got the same error:
```shell
$ git checkout -b factor-lang-revamp e886a0d36a047bc11982ca1bf5f6fa0e7dcbbe84
$ nix-build ./. -A factor-lang
$ nix-env -i result
$ factor
Gtk-Message: 02:01:13.433: Failed to load module "atk-bridge"

(factor:654335): Gtk-WARNING **: 02:01:13.560: Unable to locate theme engine in module_path: "adwaita",
Error in thread 25 (UI update, [ self ui-thread set-global update-ui-loop ]):

invalid-pixel-format-attributes
world      T{ world f ~array~ ~array~ f f ~vector~ ~array~ ~debugger~ t t f...
attributes { windowed double-buffered }

(U) Quotation: [ set-namestack init-catchstack self quot>> call => stop ]
(O) Word: update-ui-loop
(O) Word: update-ui
(O) Word: notify-queued
(O) Method: M\ world graft*
(O) Method: M\ gtk-ui-backend (open-window)
(O) Word: configure-gl
(O) Word: <pixel-format>
(O) Word: invalid-pixel-format-attributes
(O) Method: M\ object throw
(U) Quotation: [
        OBJ-CURRENT-THREAD special-object error-thread set-global
        current-continuation => error-continuation set-global
        [ original-error set-global ] [ rethrow ] bi
    ]
```
