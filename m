From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fiche: init at version 0.9.1
Date: Fri, 23 Oct 2020 15:28:09 +0000
Message-ID: <101469.c715412491@nixpkgs.nixlore.dev>
In-Reply-To: <101469@nixpkgs.nixlore.dev>
References: <101469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101469#issuecomment-715412491
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to add a service aswell, so that this can be used declaratively from your `configuration.nix` like:
```nix
services = {
  fiche = {
    enable = true;
    domain = "example.com";
    listen_addr  = "0.0.0.0";
    port = "9999";
    slug size = 3;
    output directory = "/var/dir/";
    buffer size = 2048;
    user name = fiche;
    log file = home/www/fiche-log.txt;
    banlist = [];
    whitelist = [];
    https = true; # -S command line option
  };
};
```

Should that be a separate PR? and how/where do I add such a configuration option?
