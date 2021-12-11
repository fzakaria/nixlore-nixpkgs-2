From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient.service no longer accepts configFile
Date: Sat, 11 Dec 2021 19:15:20 +0000
Message-ID: <149519.c991754434@nixpkgs.nixlore.dev>
In-Reply-To: <149519@nixpkgs.nixlore.dev>
References: <149519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149519#issuecomment-991754434
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who is running into this and waiting for the revert to hit stable, I’m using this workaround on my config:

```
systemd.services.ddclient.serviceConfig.ExecStartPre =
  let
    configFile = /* your config goes here :) */;
    preStart = "install ${configFile} /run/ddclient/ddclient.conf";
  in
  pkgs.lib.mkForce "!${pkgs.writeShellScript "ddclient-prestart" preStart}";
```
