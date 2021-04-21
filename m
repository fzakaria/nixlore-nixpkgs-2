From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Wed, 21 Apr 2021 11:15:29 +0000
Message-ID: <118005.c823981090@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-823981090
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/tonarino/innernet/blob/main/server/innernet-server%40.service I managed to get the following working:

```nix
  systemd.services.innernet-mynet = {
    description = "innernet server for mynet";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" "nss-lookup.target" ];
    wants = [ "network-online.target" "nss-lookup.target" ];
    path = with pkgs; [ iproute ];
    environment = { RUST_LOG = "info"; };
    serviceConfig = {
      Restart = "always";
      ExecStart = "${unstable.innernet}/bin/innernet-server serve mynet";
    };
  };
```
