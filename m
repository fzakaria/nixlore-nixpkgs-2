From: "mamcx" <mamcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metabase: Problem reading font data (can't send emails from dashboard)
Date: Wed, 24 Jan 2024 21:32:15 +0000
Message-ID: <215562.c1908950522@nixpkgs.nixlore.dev>
In-Reply-To: <215562@nixpkgs.nixlore.dev>
References: <215562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215562#issuecomment-1908950522
X-GitHub-Login: mamcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get hit by [this issue too](https://www.reddit.com/r/NixOS/comments/19ejovi/how_to_override_the_java_version_of_metabase/)

I tried without success to replace the JDK version:


```nix
environment.systemPackages = with pkgs; [
    htop bat fd git killall rsync tmux fzf nano ouch ripgrep pkgs.starship wget zip unzip pkgs.tailscale    
    (metabase.override { jdk11 = pkgs.jdk17; })
  ];

  systemd.services.metabase = {
    description = "Metabase server";
    wantedBy = [ "multi-user.target" ];
    wants = [ "postgresql.service" "nginx.service" ];
    after = [ "network.target" "postgresql.service" ];
    environment = {
      JAVA_OPTS = "-Dc3p0.maxPoolSize=5 -Xms128m -Xmx1024m";
      MB_DB_TYPE = "postgres";
      MB_DB_DBNAME="metabase";
      MB_DB_HOST="127.0.0.1";
      MB_DB_PORT="5432";
      MB_DB_USER="postgres";
      MB_PLUGINS_DIR = "/var/lib/metabase";
      MB_JETTY_HOST = "127.0.0.1";
      MB_JETTY_PORT = "3000";
    };

    serviceConfig = {
      DynamicUser = true;
      StateDirectory = "/var/lib/metabase";
      ExecStart = "${pkgs.metabase}/bin/metabase";
      Restart = "always";
      RestartSec = 1;
    };
  };
```
