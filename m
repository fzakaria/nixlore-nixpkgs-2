From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 7.2.2 -> 7.3.0
Date: Wed, 01 Feb 2023 18:25:43 +0000
Message-ID: <214025.c1412524282@nixpkgs.nixlore.dev>
In-Reply-To: <214025@nixpkgs.nixlore.dev>
References: <214025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214025#issuecomment-1412524282
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it locally with nixos-shell and seems to work fine :)

```
{ pkgs, ... }: {

  virtualisation.memorySize = 6000;

  networking.extraHosts = ''
    127.0.0.1 office.localhost
  '';

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud25;
    hostName = "localhost";
    config.adminpassFile = "${pkgs.writeText "adminpass" "hunter2"}";
    extraApps = with pkgs.nextcloud25Packages.apps; {
      inherit onlyoffice;
    };
    extraAppsEnable = true;
  };
  services.nginx.virtualHosts."localhost".listen = [ { addr = "127.0.0.1"; port = 8080; } ];

  services.onlyoffice = {
    enable = true;
    hostname = "office.localhost";
  };
  services.nginx.virtualHosts."office.localhost".listen = [ { addr = "127.0.0.1"; port = 8081; } ];

  services.caddy = {
    enable = true;
    virtualHosts = {
      "http://office.localhost".extraConfig = ''
        reverse_proxy http://127.0.0.1:8000 {
          # Required to circumvent bug of Onlyoffice loading mixed non-https content
          header_up X-Forwarded-Proto http
        }
      '';
      "http://localhost".extraConfig = ''
        reverse_proxy http://127.0.0.1:8080
      '';
    };
  };

}
```

![image](https://user-images.githubusercontent.com/757752/216129918-9e0c58f8-cffc-414e-bebf-6a42b1ac2fa2.png)
