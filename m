From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 7.2.2 -> 7.3.0
Date: Fri, 10 Feb 2023 08:04:57 +0000
Message-ID: <214025.c1425371826@nixpkgs.nixlore.dev>
In-Reply-To: <214025@nixpkgs.nixlore.dev>
References: <214025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214025#issuecomment-1425371826
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, any plans to officially back port this update to 22.11? I do not spot any breaking changes in the [changelog](https://github.com/ONLYOFFICE/DocumentServer/blob/master/CHANGELOG.md#730).
Furthermore, I just tested v7.3.0 with Nginx reverse proxy: Works for me.

Used config
```
  services = {
    onlyoffice = {
      enable = true;
      hostname = "onlyoffice.<...>.de";
      jwtSecretFile = "<...>";
    };
    nginx.virtualHosts.${config.services.onlyoffice.hostname} = {
      forceSSL = true;
      enableACME = true;
    };
  };
```
