From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Sat, 08 Aug 2020 10:58:24 +0000
Message-ID: <94917.c670883777@nixpkgs.nixlore.dev>
In-Reply-To: <94917@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#issuecomment-670883777
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur
- I've mentionned this PR to @louiz on xmpp:biboumi@muc.poez.io?join
- There is an upstream's `biboumi.service` generated through cmake in `pkgs.biboumi`, but it sets User=/Group= whereas this PR's uses `DynamicUser=`:
```
[Unit]
Description=Biboumi, XMPP to IRC gateway
Documentation=man:biboumi(1) https://biboumi.louiz.org
After=network.target

[Service]
Type=notify
ExecStart=/nix/store/dvg2nygqv8r73fzc7hiyin6zp6i9zl29-biboumi-8.5/bin/biboumi /etc/biboumi/biboumi.cfg
ExecReload=/bin/kill -s USR1 $MAINPID
WatchdogSec=20
Restart=always
User=nobody
Group=nobody

[Install]
WantedBy=multi-user.target
```
- Concerning tests, it would be better indeed to have something, but writting and securing this module has already exhausted me enough for this round, so I'll pass for now :P
However here's my config if that may help:
```
{ pkgs, lib, config, ... }:
let
  inherit (config) networking;
  inherit (config.services) biboumi;
  inherit (config.users) users;
in
{
services.prosody.extraConfig = ''
    Component "biboumi.${networking.domain}"
      component_secret = "useless-secret-on-loopback"
'';
services.prosody.disco_items = [
  { url = "biboumi.${networking.domain}";
    description = "Passerelle vers des serveurs IRC (Internet Relay Chat)"; }
];
networking.nftables.ruleset = ''
  add rule inet filter net2fw tcp dport ${toString biboumi.settings.identd_port} counter accept comment "identd"
  add rule inet filter fw2net meta skuid ${users.biboumi.name} meta l4proto tcp counter accept comment "Biboumi"
'';
users.users.biboumi.isSystemUser = true;
systemd.services.biboumi.after = ["prosody.service"];
services.biboumi = {
  enable = true;
  settings = {
    hostname = "biboumi.${networking.domain}";
    password = "useless-secret-on-loopback";
    xmpp_server_ip = "127.0.0.1";
    port = 5347;
    admin = lib.concatStringsSep ":" [
      "julm@${networking.domain}"
    ];
    #fixed_irc_server = "";
    persistent_by_default = true;
    realname_customization = true;
    realname_from_jid = false;
    log_level = 1;
  };
};
}
```
