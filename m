From: "evandeaubl" <evandeaubl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded interface sometimes fails to get an IP address at boot
Date: Sat, 28 Oct 2023 23:19:54 +0000
Message-ID: <248407.c1783940922@nixpkgs.nixlore.dev>
In-Reply-To: <248407@nixpkgs.nixlore.dev>
References: <248407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248407#issuecomment-1783940922
X-GitHub-Login: evandeaubl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also reproduced this on a server machine of mine, much more consistently (every time). The `down`/`up` workaround also works for me.

```
[evan@server01:~]$ nix run nixpkgs#nix-info -- -m -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `not found`
```

```
  networking.bonds = {
    bond0 = {
      interfaces = [ "eno1" "eno2" ];
      driverOptions = {
        miimon = "100";
        mode = "802.3ad";
        xmit_hash_policy = "layer3+4";
        lacp_rate = "fast";
      };
    };
  };
  networking.useDHCP = false;
  networking.interfaces.bond0.useDHCP = true;
```
