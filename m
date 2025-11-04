From: "Naharie" <Naharie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn-GUI fails to connect
Date: Tue, 04 Nov 2025 09:23:44 +0000
Message-ID: <128114.c3484846331@nixpkgs.nixlore.dev>
In-Reply-To: <128114@nixpkgs.nixlore.dev>
References: <128114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128114#issuecomment-3484846331
X-GitHub-Login: Naharie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MrFlacko's comment was very helpful. I had the same problem as it turns out. Forcing the use of systemd-resolved along side openvpn fixed it. I was already using network manager, so I made the following changes:
```nix
networking =
  networkmanager =
    dns = "systemd-resolved";
    plugins = [ 
      pkgs.networkmanager-openvpn 
    ];
  };
  firewall =
    checkReversePath = false;
  };
};

services.resolved.enable = true;

environment.systemPackages = with pkgs; [
  networkmanager-openvpn
];
```

Notably I never explicitly enabled either wireguard or openvpn before. It worked before 25.05, though, so something must have changed about what exactly the options I have set pull in.
