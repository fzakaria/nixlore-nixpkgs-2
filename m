From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: Add openFirewall option
Date: Thu, 19 Oct 2023 13:18:33 +0000
Message-ID: <176539.c1770973593@nixpkgs.nixlore.dev>
In-Reply-To: <176539@nixpkgs.nixlore.dev>
References: <176539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176539#issuecomment-1770973593
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @klemensn Updated the pull request. It now parses the ports in `cfg.listenAddresses` and puts them into `networking.firewall.allowedTCPPorts`.


Tested it with `nixos-shell` and 
```
{ pkgs, ... }: {
  services.printing = {
    enable = true;
    listenAddresses = [
      "*:631"
      "127.0.0.1:632"
    ];
    openFirewall = true;
  };

  networking.firewall.enable = true;
  environment.systemPackages = [ pkgs.nftables ];
}
```
