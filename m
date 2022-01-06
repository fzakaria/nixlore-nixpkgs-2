From: "AlessandroEmm" <AlessandroEmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi Service doesn't let devices join.
Date: Thu, 06 Jan 2022 17:48:40 +0000
Message-ID: <153747.c1006790607@nixpkgs.nixlore.dev>
In-Reply-To: <153747@nixpkgs.nixlore.dev>
References: <153747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153747#issuecomment-1006790607
X-GitHub-Login: AlessandroEmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my config is so generic that i didnt think about it:

```  
 nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
      "unifi-controller"
    ];

  systemd.services.unifi.serviceConfig.ExecStart = lib.mkForce  [
    ""
    "${config.services.unifi.jrePackage}/bin/java -Djava.awt.headless=true  -jar /var/lib/unifi/lib/ace.jar start"
  ];

services.unifi = {
    enable = true;
    unifiPackage = pkgs.unifiStable;
    openPorts = true;
    jrePackage = pkgs.jre8_headless;
  };

```

2. Firewalls are deactivated, and connectivity from the devices SSH Terminal seems to work. It's very apparent because for every request/error on the client i get the stacktrace on the server.
