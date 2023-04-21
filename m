From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tailscale: support nginx-auth
Date: Fri, 21 Apr 2023 03:09:18 +0000
Message-ID: <227380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227380
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The nixpkgs tailscale package (and the NixOS module)  should support the [tailscale nginx-auth proxy](https://tailscale.com/blog/tailscale-auth-nginx/).

I have a working configuration with nginx-auth enabled:

```
  services.tailscale = {
    enable = true;
    permitCertUid = "caddy";
    package = pkgs.tailscale.override {
      buildGoModule = args: pkgs.buildGoModule (args // {
        subPackages = args.subPackages ++ [ "cmd/nginx-auth" ];
        postInstall = args.postInstall + ''
          sed -i -e "s#/usr/sbin/tailscale.#$out/bin/#" ./cmd/nginx-auth/tailscale.nginx-auth.service
          install -D -m0444 -t $out/lib/systemd/system ./cmd/nginx-auth/tailscale.nginx-auth.service
          sed -i -e "s#/var/run#/run#" ./cmd/nginx-auth/tailscale.nginx-auth.socket
          sed -i -e "/^Wants/d" ./cmd/nginx-auth/tailscale.nginx-auth.service
          sed -i -e "/^After/d" ./cmd/nginx-auth/tailscale.nginx-auth.service
          install -D -m0444 -t $out/lib/systemd/system ./cmd/nginx-auth/tailscale.nginx-auth.socket
        '';
      });
    };
  };
  systemd.sockets."tailscale.nginx-auth".wantedBy = [ "multi-user.target" ];
  systemd.services."tailscale.nginx-auth".after = [ ];
  systemd.services."tailscale.nginx-auth".wants = [ ];
```

Is there interest in getting this into nixpkgs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227380
