From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Sun, 22 Nov 2020 21:12:57 +0000
Message-ID: <104520.c731847959@nixpkgs.nixlore.dev>
In-Reply-To: <104520@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#issuecomment-731847959
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example configuration:
```
  services.samba-wsdd = {
    enable = true;
    interface = "eno1";
    workgroup = "WORKGROUP";
    hostname = "FILESERVER";
    extraOptions = [ "--verbose" "--ipv4only" ];
  };

  services.samba = {
    enable = true;
    enableNmbd = true;
    enableWinbindd = false;
    nsswins = false;
    package = pkgs.samba4Minimal;
    securityType = "user";
    extraConfig = ''
      workgroup = WORKGROUP
      netbios name = FILESERVER
...
```
