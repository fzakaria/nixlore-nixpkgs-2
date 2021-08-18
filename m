From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Wed, 18 Aug 2021 01:48:36 +0000
Message-ID: <111852.c900749697@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-900749697
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue with `podman` as well. I'm no expert in iptables, but it seems podman handles container's rules through `FORWARD` table, therefore `INPUT` rules like open ports are completely ignored. `FORWARD` default policy is `ACCEPT`, so everything gets accepted. `podman` also creates a few chains to handle this (`CNI-FORWARD`, `CNI-ADMIN`), so I managed to filter my container's input with something like this:
```
  networking = {
    firewall = {
      ...
      extraCommands = ''
        ip46tables -P FORWARD DROP
        ip46tables -N CNI-ADMIN || true
        ip46tables -A CNI-ADMIN -p tcp --dport 30303:30304 -j ACCEPT
        ip46tables -A CNI-ADMIN -p udp --dport 30303:30304 -j ACCEPT
      '';
      extraStopCommands = ''
        ip46tables -D CNI-ADMIN -p tcp --dport 30303:30304 -j ACCEPT || true
        ip46tables -D CNI-ADMIN -p udp --dport 30303:30304 -j ACCEPT || true
        ip46tables -P FORWARD ACCEPT
      '';
    };
  };
```
