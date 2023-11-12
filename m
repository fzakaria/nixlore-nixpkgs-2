From: "dev-a-loper" <dev-a-loper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nekoray
Date: Sun, 12 Nov 2023 07:04:46 +0000
Message-ID: <244451.c1807028834@nixpkgs.nixlore.dev>
In-Reply-To: <244451@nixpkgs.nixlore.dev>
References: <244451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244451#issuecomment-1807028834
X-GitHub-Login: dev-a-loper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone waiting for this to be available I suggest v2raya 
it has a web based gui 
this is how I have it in my nixos configuration
```nix
systemd.services.v2raya = {
    enable = true;
    description = "v2rayA gui client";
    after = [ "network.target" ];
    serviceConfig = {
      Restart = "always";
      ExecStart = "${unstable.v2raya}/bin/v2rayA";
    };
    path = with pkgs; [ iptables bash ];
    wantedBy = [ "multi-user.target" ];

  }
```
