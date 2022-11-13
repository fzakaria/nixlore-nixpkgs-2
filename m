From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: init
Date: Sun, 13 Nov 2022 16:18:27 +0000
Message-ID: <197373.c1312767938@nixpkgs.nixlore.dev>
In-Reply-To: <197373@nixpkgs.nixlore.dev>
References: <197373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197373#issuecomment-1312767938
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it's finally working. The current syntax is a bit different
```
  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud25;
    hostName = "localhost";
    config.adminpassFile = "${pkgs.writeText "adminpass" "hunter2"}";
    extraApps = with pkgs.nextcloud25Packages.apps; {
      mail = mail;
      calendar = calendar;
      contacts = contacts;
    };
    extraAppsEnable = true;
  };
```
the doubled mention of the app ids if somehow required by the nextcloud module. maybe someone knows a bit cleaner or nicer syntax.
