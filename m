From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS guest on VMware ESXi loosing network connection
Date: Wed, 27 Jul 2022 17:36:20 +0000
Message-ID: <182619.c1197087163@nixpkgs.nixlore.dev>
In-Reply-To: <182619@nixpkgs.nixlore.dev>
References: <182619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182619#issuecomment-1197087163
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a band-aid for this by creating a service that pings the server's own local IP once a minute.  The band-aid is working.

```
systemd.services.pingfix = {
  path = with pkgs; [ iputils ];
  serviceConfig.Restart = "always";
  script = ''
    set -x
    ping ${ip} -i 60
  '';
};
```
