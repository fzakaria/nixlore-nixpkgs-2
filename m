From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: change authorizedKeysFiles
Date: Sun, 09 Aug 2020 14:49:13 +0000
Message-ID: <94434.c671061054@nixpkgs.nixlore.dev>
In-Reply-To: <94434@nixpkgs.nixlore.dev>
References: <94434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94434#issuecomment-671061054
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked with this variant:
`default/services/sshd.nix`
```
{ lib, ... }:
{
  services.openssh = with lib; {
...
    authorizedKeysFiles = mkForce [
      "/etc/ssh/authorized_keys.d/%u"
    ];
...
```

`servers/vm-test/services/sshd.nix`
```
    services.openssh = with lib; mkForce {
      authorizedKeysFiles = [ /var/lib/gitea/.ssh/authorized_keys" ];
    };
```
