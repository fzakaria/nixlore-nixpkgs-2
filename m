From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: declare proper `app_id` for wrapped executables
Date: Fri, 18 Feb 2022 19:19:05 +0000
Message-ID: <150262.c1045049903@nixpkgs.nixlore.dev>
In-Reply-To: <150262@nixpkgs.nixlore.dev>
References: <150262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150262#issuecomment-1045049903
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm sure.  In fact, it still does, except for the window that asks me my smartcard passphrase (the window asking me to insert the smartcard floats, and the passphrase one used to but doesn't since [`85b180f1b014`](https://dev.gnupg.org/rP85b180f1b0148a07d51d244deb1a1245c9008cc3) ("qt: Show hint if passphrase is shown and formatting is enabled")).  I tested this config in a stateless VM:

```nix
{ pkgs, ... }:

let
  gpg-agent-conf = pkgs.writeText "gpg-agent.conf" ''
    pinentry-program ${pkgs.pinentry.qt}/bin/pinentry
  '';
in

{
  systemd.tmpfiles.rules = [
    "d /home/qyliss/.gnupg 0700 qyliss users"
    "L+ /home/qyliss/.gnupg/gpg-agent.conf - - - - ${gpg-agent-conf}"
  ];

  environment.etc."sway/config.d/qyliss.conf".source = pkgs.writeText "qyliss.conf" ''
    input * xkb_layout dvorak
    exec foot
  '';

  environment.systemPackages = with pkgs; [ gnupg ];

  programs.sway.enable = true;
  programs.sway.extraPackages = with pkgs; [ foot ];
}
```
