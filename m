From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable the qbittorrent-nox@.service SystemD service unit
Date: Mon, 04 Sep 2023 06:13:10 +0000
Message-ID: <236736.c1704670598@nixpkgs.nixlore.dev>
In-Reply-To: <236736@nixpkgs.nixlore.dev>
References: <236736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236736#issuecomment-1704670598
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is not how systemd services are enabled on NixOS. Adapting the example mentioned in https://github.com/NixOS/nixpkgs/issues/80933#issuecomment-1295396500:

```nix
  environment.systemPackages = [pkgs.qbittorrent-nox];
  systemd = {
    packages = [pkgs.qbittorrent-nox];
    services."qbittorrent-nox@example" = {
      overrideStrategy = "asDropin";
      wantedBy = ["multi-user.target"];
    };
  };
```
(replace `example` here, of course.)
