From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factor is not runnable
Date: Tue, 17 May 2022 16:53:16 +0000
Message-ID: <136400.c1129099881@nixpkgs.nixlore.dev>
In-Reply-To: <136400@nixpkgs.nixlore.dev>
References: <136400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136400#issuecomment-1129099881
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was, I guess. At least in part.

Part of the problem here was that `nix shell` puts the given package later in `$PATH` than my existing profile, where there was a broken `factor`. When I removed that one and tried `nixGL factor` inside `nix shell`, it worked. When I tried calling just `factor` inside `nix shell -i`, I get a working terminal REPL.

But when I try just `factor` inside `nix shell` without `-i`, I still got this error:
```
Gtk-Message: 18:48:26.661: Failed to load module "atk-bridge"

(factor:281854): Gtk-WARNING **: 18:48:26.782: Impossible de trouver le moteur de thème dans module_path : « adwaita »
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
