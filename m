From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.prometheus.exporters.systemd: pass extraFlags to the exporter
Date: Fri, 28 Jan 2022 14:43:51 +0000
Message-ID: <144329.c1024289332@nixpkgs.nixlore.dev>
In-Reply-To: <144329@nixpkgs.nixlore.dev>
References: <144329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144329#issuecomment-1024289332
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should be changed to something like this:

services.prometheus.exporters.systemd: pass extraFlags to the exporter

Apart from that, I tested it like this:

```
let
  nixpkgsSrc = fetchTarball {
    url = "https://github.com/ratorx/nixpkgs/archive/patch-2.tar.gz";
    sha256 = "0xvh0jk7adha0zj9zaq7mjxwzwlp9avwpqqdxr3yszlg1i4nwp7i";
  };

  module = "services/monitoring/prometheus/exporters.nix";
in
{
  disabledModules = [ module ];
  imports = [ "${nixpkgsSrc}/nixos/modules/${module}" ];
  

  services.prometheus = {
    exporters = {
      systemd = {
        enable = true;
        listenAddress = "127.0.0.1";
        extraFlags = [ "--collector.enable-restart-count" "--collector.enable-ip-accounting" ];
      };
    };
  };
}
```

Works for me, I see restart count and ip metrics on the prometheus endpoint.

Thanks a lot, can we get this in any maybe even backported to 21.11?
