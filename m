From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg libinput configuration is ignored
Date: Tue, 23 Aug 2022 16:55:49 +0000
Message-ID: <188046.c1224345131@nixpkgs.nixlore.dev>
In-Reply-To: <188046@nixpkgs.nixlore.dev>
References: <188046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188046#issuecomment-1224345131
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/50f9b3107a09ed35bbf3f9ab36ad2683619debd2/nixos/modules/services/x11/xserver.nix#L637-L642

This seems to be the culprit of your issue. It is defined here:

https://github.com/NixOS/nixpkgs/blame/50f9b3107a09ed35bbf3f9ab36ad2683619debd2/nixos/modules/services/x11/xserver.nix#L188-L195

So setting `services.xserver.exportConfiguration = true;` should solve the issue.

The strange thing is that this is not set on mine config and it still works. It is probably set indirect in some other place, and GDM itself doesn't 🤔 ?

Edit: yeah, exactly. I use `sx` and `sx` itself sets it: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sx.nix#L28
