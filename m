From: "agarden" <agarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Tue, 19 Oct 2021 14:39:52 +0000
Message-ID: <120352.c946793212@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-946793212
X-GitHub-Login: agarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I missed the notification back in August. Here are the relevant bits of my config, still working smoothly:
```
  services.dbus.packages = [ openvpn3Nixpkgs.openvpn3 ];
  users = {
    users = {
      openvpn = { isNormalUser = true; group = "openvpn"; };
    };
    groups = {
      openvpn = {};
    };
  };
  environment.systemPackages = with pkgs; [ openvpn3Nixpkgs.openvpn3 ];
```
