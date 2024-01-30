From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Tue, 30 Jan 2024 09:03:47 +0000
Message-ID: <247118.c1916369986@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#issuecomment-1916369986
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled upon this after being 90% done with setting this up for myself.
One thing that would be nice is being able to pass also the turn password via a file. This is how I did that:
```nix
services.coturn = mkIf cfg.createCoturn {
  enable = true;
  lt-cred-mech = true;
  no-cli = true;
  extraConfig = ''
    fingerprint
    no-software-attribute
    external-ip=${domain}
  '';
};

systemd.services.coturn.serviceConfig = mkIf cfg.createCoturn {
  EnvironmentFile = "/run/secrets/netbird";
  ExecStart = lib.mkForce ''
    ${pkgs.coturn}/bin/turnserver -c /run/coturn/turnserver.cfg --user="''${COTURN_USER}:''${COTURN_PASSWORD}"
  '';
};
```
Also, the createNginx option could optionally accept a `listen` config, for people that use a seperate reverse proxy
