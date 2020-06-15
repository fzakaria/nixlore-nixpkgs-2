From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pam: ability to calls an external command
Date: Mon, 15 Jun 2020 14:15:17 +0000
Message-ID: <90488.c644161492@nixpkgs.nixlore.dev>
In-Reply-To: <90488@nixpkgs.nixlore.dev>
References: <90488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90488#issuecomment-644161492
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is how I use this:
```nix
{ config, lib, pkgs, ... }:
let
  notify = with pkgs; writeScriptBin "login-email-notification" ''
    #! ${runtimeShell} -e

    EMAIL_FROM="system@example.com"
    EMAIL_TO="admin@example.com"

    SUBJECT="SSH Login ''${PAM_USER}@''$(hostname).''$(domainname)"

    MESSAGE="
    A user signed into your server through SSH.

    User: ''${PAM_USER}
    Host: ''$(hostname).''$(domainname)

    From IP address: ''${PAM_RHOST}

    if [ ''${PAM_TYPE} = "open_session" ]; then
      echo "''${MESSAGE}" | ${pkgs.mailutils}/bin/mail -n -a From:"''${EMAIL_FROM}" -s "''${SUBJECT}" "''${EMAIL_TO}"
    fi

    exit 0

  '';
in
{
  security.pam.services.sshd.externalCommand = {
    type = "session";
    control = "required";
    command = "${notify}/bin/login-email-notification";
  };
}
```
