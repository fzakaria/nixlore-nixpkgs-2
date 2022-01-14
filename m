From: "Jethril" <Jethril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Custom getty systemd unit is generated with errors on unstable
Date: Fri, 14 Jan 2022 09:16:13 +0000
Message-ID: <140304.c1012941995@nixpkgs.nixlore.dev>
In-Reply-To: <140304@nixpkgs.nixlore.dev>
References: <140304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140304#issuecomment-1012941995
X-GitHub-Login: Jethril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround for the autologin issue, I wrote the following configuration (tested on NixOS 21.11):

```nix
{ pkgs }:
let
  script = pkgs.writeText "login-program.sh" ''
    if [[ "$(tty)" == '/dev/tty1' ]]; then
      ${pkgs.shadow}/bin/login -f some-user;
    else
      ${pkgs.shadow}/bin/login;
    fi
  '';
in
  {
    getty = {
      loginProgram = "${pkgs.bash}/bin/sh";
      loginOptions = toString script;
      extraArgs = [ "--skip-login" ];
    };
  }
```
