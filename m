From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible (?) to customise DBus system config
Date: Fri, 12 Jul 2024 16:44:18 +0000
Message-ID: <100205.c2225948931@nixpkgs.nixlore.dev>
In-Reply-To: <100205@nixpkgs.nixlore.dev>
References: <100205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100205#issuecomment-2225948931
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tested this:
```nix
{ pkgs, lib, ... }:
{
  services.dbus.packages = lib.mkAfter
  [
    (pkgs.linkFarm "extra-dbus-config"
    {
      "share/dbus-1/system.d/prometheus-connection-limits.conf" = pkgs.writers.writeText "prometheus-connection-limits.conf" ''
        <busconfig>
          <limit name="max_replies_per_connection">1024</limit>
        </busconfig>
      '';
    })
  ];
}
```
The problem I had was that the default limit (128) was too low for the prometheus systemd exporter and I just raised it like that and it works.
I am not sure if there are any options that *cannot* be changed like that, but I assume for most of those options you would want to override the entire directory using *lib.mkForce* as described above.

I suspect that this issue can be closed.
